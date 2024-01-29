From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Mon, 29 Jan 2024 10:05:21 +0000
Message-ID: <279591.rc1469354825@nixpkgs.nixlore.dev>
In-Reply-To: <279591.patch.a44fef7dee72@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev> <279591.patch.a44fef7dee72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#discussion_r1469354825
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -93,6 +93,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>    - `systemd.oomd.enableUserServices` is renamed to `systemd.oomd.enableUserSlices`.
>  
> +- `els_dap` binary is not longer shipped inside `erlang-ls` package starting from version `0.50.0`. `els_dap` will probably become a standalone package.

```suggestion
  - `els_dap` binary is not longer shipped inside `erlang-ls` package starting from version `0.50.0`. `els_dap` will probably become a standalone package.
```
