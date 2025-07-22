From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Tue, 22 Jul 2025 19:39:31 +0000
Message-ID: <425419.c3104600866@nixpkgs.nixlore.dev>
In-Reply-To: <425419@nixpkgs.nixlore.dev>
References: <425419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425419#issuecomment-3104600866
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425419`
Commit: `5a77b9e411974ea99f79dabb05bf9035f97ffc18`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- documenso
- shadcn

  :white_check_mark: 147 packages built:

- aonsoku
- apache-answer
- artalk
- astro-language-server
- authelia
- autobrr
- autoprefixer
- backrest
- bash-language-server
- bumpp
- cdxgen
- clash-verge-rev
- codex
- concurrently
- daed
- deltachat-desktop
- discourse
- discourseAllPlugins
- emmet-language-server
- en-croissant
- equibop
- equicord
- etherpad-lite
- fedistar
- filebrowser
- firezone-gui-client
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- flood
- follow
- froide (python312Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python312Packages.froide.dist)
- ghostfolio
- gitbutler
- gitify
- goofcord
- gui-for-clash
- gui-for-singbox
- heroic
- heroic-unwrapped
- homebox
- homepage-dashboard
- homer
- it-tools
- jellyseerr
- karakeep
- legcord
- lemmy-ui
- memos
- metacubexd
- misskey
- modrinth-app
- modrinth-app-unwrapped
- moonfire-nvr
- moonlight
- n8n
- ni
- nixpkgs-manual
- ocis
- overlayed
- paperless-ngx
- paperless-ngx.dist
- parca
- pds
- pgrok
- pgrok.server
- pingvin-share.backend
- piped
- podman-desktop
- porn-vault
- pot
- prisma
- private-gpt
- private-gpt.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.froide
- python313Packages.froide.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- quantframe
- readest
- rembg
- rembg.dist
- renovate
- rmfakecloud
- rquickshare
- rquickshare-legacy
- rsshub
- satisfactorymodmanager
- signal-desktop
- siyuan
- sketchybar-app-font
- slimevr
- stylelint-lsp
- surrealist
- synchrony
- syncyomi
- tabby-agent
- tailwindcss-language-server
- taler-challenger
- taler-merchant
- taler-sync
- taler-wallet-core
- taze
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- typespec
- vencord
- vencord-web-extension
- vesktop
- vikunja
- voicevox
- vtsls
- wealthfolio
- webcord-vencord
- wox
- wrangler
- youtube-music
- zammad
- zashboard
- zenn-cli
- zigbee2mqtt_2
- zipline

---

Error logs: `x86_64-linux`

documenso
<pre>
./pages/api/documents/[id]/send.ts:45:29
Type error: Parameter 'recipient' implicitly has an 'any' type.

  43 |
  44 |   let sentRequests = 0;
> 45 |   recipients.forEach(async (recipient) => {
     |                             ^
  46 |     await sendSigningRequest(recipient, document, user).catch((err) => {
  47 |       console.log(err);
  48 |       return res.status(502).end("Coud not send request for signing.");
info  - Linting and checking validity of types ..
ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

shadcn
<pre>patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nu: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/ni: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nci: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nlx: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/na: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsup-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nun: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
/nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nr: interpreter directive changed from "#!/bin/sh" to "/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/sh"
ERROR: noBrokenSymlinks: the symlink /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/www points to a missing target: /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/apps/www
ERROR: noBrokenSymlinks: the symlink /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/next-template points to a missing target: /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/templates/next-template
ERROR: noBrokenSymlinks: the symlink /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/shadcn-ui points to a missing target: /nix/store/n7nii9b2036wkgsb5l371b4q7l431wva-shadcn-2.0.3/lib/packages/cli
ERROR: noBrokenSymlinks: found 3 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
