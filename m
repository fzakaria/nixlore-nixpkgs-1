From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: build with get-authkey
Date: Sat, 10 May 2025 05:22:11 +0000
Message-ID: <405769.rc2082847037@nixpkgs.nixlore.dev>
In-Reply-To: <405769.rc2082783216@nixpkgs.nixlore.dev>
References: <405769@nixpkgs.nixlore.dev> <405769.rc2082783216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405769#discussion_r2082847037
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -160,6 +161,7 @@ buildGoModule {
>        ln -s $out/bin/tailscaled $out/bin/tailscale
>        moveToOutput "bin/derper" "$derper"
>        moveToOutput "bin/derpprobe" "$derper"
> +      mv $out/bin/get-authkey $out/bin/tailscale-get-authkey

Sure 👍 
Reverted the change
