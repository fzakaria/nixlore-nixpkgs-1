From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchZip: add repack option
Date: Sun, 25 Feb 2024 03:17:10 +0000
Message-ID: <291178.rc1501734555@nixpkgs.nixlore.dev>
In-Reply-To: <291178.rc1501695237@nixpkgs.nixlore.dev>
References: <291178@nixpkgs.nixlore.dev> <291178.rc1501695237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291178#discussion_r1501734555
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -70,8 +77,17 @@ fetchurl ({
>      '') + ''
>        ${postFetch}
>        ${extraPostFetch}
> +    '' + (if (repack == true) then ''

doh, right
thanks!
