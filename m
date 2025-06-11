From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.4.2 -> 1.5.1
Date: Wed, 11 Jun 2025 19:33:13 +0000
Message-ID: <415552.rc2140922412@nixpkgs.nixlore.dev>
In-Reply-To: <415552.patch.099900130272@nixpkgs.nixlore.dev>
References: <415552@nixpkgs.nixlore.dev> <415552.patch.099900130272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415552#discussion_r2140922412
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
> @@ -31,7 +31,6 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

This has been introduced (in cfac8936f09272ac851c4e4573f88ddce5bfc260) to reduce the binary size and it seems to be set on a lot of Go packages in nixpkgs.

Why do you want to remove this flag?
