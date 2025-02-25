From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_9: 9.15.5 -> 9.15.7
Date: Tue, 25 Feb 2025 15:18:03 +0000
Message-ID: <384815.c2682344804@nixpkgs.nixlore.dev>
In-Reply-To: <384815@nixpkgs.nixlore.dev>
References: <384815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384815#issuecomment-2682344804
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`n8n` builds on master, I'll investigate why it's failing on this PR, haven't looked at other failures yet.

Edit: most likely fixed by 9.15.7

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384815`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 27 packages failed to build:

- backrest
- documenso
- follow
- gitbutler
- n8n
- private-gpt
- private-gpt.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- rquickshare
- shadcn
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- typespec
- wrangler

  :white_check_mark: 78 packages built:

- apache-answer
- artalk
- astro-language-server
- autobrr
- autoprefixer
- cdxgen
- clash-verge-rev
- daed
- deltachat-desktop
- en-croissant
- equibop
- equicord
- flood
- gitify
- goofcord
- gui-for-clash
- gui-for-singbox
- heroic
- heroic-unwrapped
- hoarder
- homebox
- homer
- jellyseerr
- legcord
- lemmy-ui
- metacubexd
- misskey
- modrinth-app
- modrinth-app-unwrapped
- moonfire-nvr
- moonlight
- ni
- ocis
- overlayed
- parca
- pds
- pgrok
- pgrok.server
- pingvin-share.backend
- piped
- pnpm_9
- podman-desktop
- porn-vault
- postcss-cli
- pot
- prisma
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- rmfakecloud
- rquickshare-legacy
- rsshub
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
- teleport_17
- teleport_17.client
- vencord
- vencord-web-extension
- vesktop
- vikunja
- wealthfolio
- webcord-vencord
- zammad
- zenn-cli
- zipline
