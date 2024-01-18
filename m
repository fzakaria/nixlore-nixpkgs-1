From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Thu, 18 Jan 2024 23:34:01 +0000
Message-ID: <277633.rc1458084305@nixpkgs.nixlore.dev>
In-Reply-To: <277633.rc1438905807@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.rc1438905807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1458084305
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -110,6 +112,38 @@ in
>        example = "installer";
>      };
>  
> +    image = {
> +
> +      id = lib.mkOption {

Mhmm I think this field shouldn't be part of os-release if you're not building an image. I don't believe we should derive these from ID or BUILD_ID. Not a super strong opinion though, just my gut feeling.
