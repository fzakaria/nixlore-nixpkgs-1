From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 12:56:11 +0000
Message-ID: <399426.c2815400212@nixpkgs.nixlore.dev>
In-Reply-To: <399426@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#issuecomment-2815400212
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked this on top of master and ran `nixpkgs-review` there:
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- discourse
- discourseAllPlugins

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 7 packages failed to build:

- fx-cast-bridge
- matrix-appservice-slack
- mealie
- mealie.dist
- mx-puppet-discord
- open-stage-control
- openvscode-server

  :white_check_mark: 12 packages built:

- base16-builder
- clever-tools
- db-rest
- lemmy-ui
- meshcentral
- nixpkgs-manual
- onlykey
- peertube
- peertube.cli
- peertube.runner
- redisinsight
- slskd

---

I think considering the rather low amount of rebuilds this could also point at master.
All of the breakages except `mx-puppet-discord` are caused by this PR
