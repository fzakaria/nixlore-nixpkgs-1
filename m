From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.4.2 -> 1.5.1
Date: Tue, 17 Jun 2025 16:01:20 +0000
Message-ID: <415552.rc2152640063@nixpkgs.nixlore.dev>
In-Reply-To: <415552.rc2140922412@nixpkgs.nixlore.dev>
References: <415552@nixpkgs.nixlore.dev> <415552.rc2140922412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415552#discussion_r2152640063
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

I didn't know about this. Thank you.
