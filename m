From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder{-,gtk}: 4.2.1 -> 4.2.3
Date: Thu, 24 Oct 2024 14:50:28 +0000
Message-ID: <349665.c2435516862@nixpkgs.nixlore.dev>
In-Reply-To: <349665@nixpkgs.nixlore.dev>
References: <349665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349665#issuecomment-2435516862
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Using `--eval local`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349665 --extra-nixpkgs-config '{ allowAliases = false; allowBroken = false; allowUnfree = true; checkMeta = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gpu-screen-recorder
- gpu-screen-recorder-gtk
