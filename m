From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: 0.0.20230223 -> 0-unstable-2023-12-11; unbreak
Date: Wed, 09 Apr 2025 18:05:02 +0000
Message-ID: <396987.rc2035874298@nixpkgs.nixlore.dev>
In-Reply-To: <396987.rc2034687371@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev> <396987.rc2034687371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987#discussion_r2035874298
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
> +
> +    subPackages = [ "." ];
> +
> +    ldflags = [
> +      "-s"
> +      "-w"

In my defense, [it was there before](https://github.com/NixOS/nixpkgs/blob/b1dd7557c35fc758a00fd27524c105d0f6c4f1d0/pkgs/tools/networking/wireguard-go/default.nix#L29). 😉
