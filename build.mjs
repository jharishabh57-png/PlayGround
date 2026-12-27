import { cp, mkdir, rm } from 'node:fs/promises'
import { resolve } from 'node:path'

const project = process.cwd()
const source = resolve(project, 'public')
const output = resolve(project, 'dist')
await rm(output, { recursive: true, force: true })
await mkdir(output, { recursive: true })
await cp(source, output, { recursive: true })
console.log(`Built static app: ${output}`)
