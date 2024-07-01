From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add darwin support
Date: Mon, 01 Jul 2024 07:06:57 +0000
Message-ID: <313973.r2150588238@nixpkgs.nixlore.dev>
In-Reply-To: <313973@nixpkgs.nixlore.dev>
References: <313973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313973#pullrequestreview-2150588238
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built successfully with nix community `aarch64-darwin` builder.

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/313973/merge#teams-for-linux" --print-out-paths
[41.4 MiB DL] evaluating derivation 'github:nixos/nixpk
/nix/store/7ka7fxbidqjrb6j6q38am2xbbdc41b3x-teams-for-linux-1.4.27
nix build "github:nixos/nixpkgs/refs/pull/313973/merge#teams-for-linux"   2.50s user 12.19s system 13% cpu 1:45.29 total
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
