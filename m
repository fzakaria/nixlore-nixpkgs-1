From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekstd: init at 0.2.2
Date: Sun, 16 Mar 2025 17:40:30 +0000
Message-ID: <387636.rc1997669415@nixpkgs.nixlore.dev>
In-Reply-To: <387636.rc1997665881@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev> <387636.rc1997665881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636#discussion_r1997669415
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -89,11 +90,13 @@ let
>    compressionPkg = {
>      "zstd" = zstd;
>      "xz" = xz;
> +    "zstd-seekable" = zeekstd;

I agree, the only downside would be a few kib of extra metadata, but that should be negligible compared to the size of an image.
