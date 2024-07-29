From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wayfire: fix import file with settings required to start service
Date: Mon, 29 Jul 2024 16:31:02 +0000
Message-ID: <322312.r2205449454@nixpkgs.nixlore.dev>
In-Reply-To: <322312@nixpkgs.nixlore.dev>
References: <322312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322312#pullrequestreview-2205449454
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, built NixOS manual and checked the options

```bash
nix build github:nixos/nixpkgs/refs/pull/322312/merge#htmlDocs.nixosManual.x86_64-linux --print-out-paths 
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
