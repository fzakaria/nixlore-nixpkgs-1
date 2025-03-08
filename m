From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_9: 9.15.5 -> 9.15.7
Date: Sat, 08 Mar 2025 11:34:49 +0000
Message-ID: <384815.c2708223692@nixpkgs.nixlore.dev>
In-Reply-To: <384815@nixpkgs.nixlore.dev>
References: <384815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384815#issuecomment-2708223692
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are unrelated and reported. Some packages were failing for me due to lack of hardware resources (especially on aarch64-linux, gitbutler and gradio-sans-reverse-dependencies require a lot of ram).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384815 --skip-package follow --skip-package shadcn --skip-package wrangler --skip-package typespec --skip-package backrest --skip-package documenso`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 104 packages built:

- apache-answer
- artalk
- astro-language-server
- autobrr
- autoprefixer
- bumpp
- cdxgen
- clash-verge-rev
- daed
- deltachat-desktop
- en-croissant
- equibop
- equicord
- flood
- ghostfolio
- gitbutler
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
- n8n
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
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- renovate
- rmfakecloud
- rquickshare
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
- taze
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_17
- teleport_17.client
- vencord
- vencord-web-extension
- vesktop
- vikunja
- voicevox
- wealthfolio
- webcord-vencord
- zammad
- zenn-cli
- zigbee2mqtt_2
- zipline

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384815 --skip-package python313Packages.gradio-client --skip-package documenso --skip-package python312Packages.gradio-pdf --skip-package shadcn --skip-package gitbutler --skip-packa
ge python312Packages.gradio --skip-package typespec --skip-package python313Packages.gradio-pdf --skip-package backrest --skip-package python313Packages.gradio --skip-package follow --skip-package wrangler --sk
ip-package python312Packages.gradio-client`

---
### `aarch64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- froide
- froide.dist
- modrinth-app
- modrinth-app-unwrapped
- private-gpt
- private-gpt.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 83 packages built:

- apache-answer
- artalk
- astro-language-server
- autobrr
- autoprefixer
- bumpp
- cdxgen
- clash-verge-rev
- daed
- deltachat-desktop
- en-croissant
- equibop
- equicord
- flood
- ghostfolio
- gitify
- goofcord
- gui-for-clash
- gui-for-singbox
- hoarder
- homebox
- homer
- jellyseerr
- legcord
- lemmy-ui
- metacubexd
- misskey
- moonfire-nvr
- moonlight
- n8n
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
- rquickshare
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
- taze
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_17
- teleport_17.client
- vencord
- vencord-web-extension
- vesktop
- vikunja
- voicevox
- wealthfolio
- webcord-vencord
- zammad
- zenn-cli
- zigbee2mqtt_2
- zipline
