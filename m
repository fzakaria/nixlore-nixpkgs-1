From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Thu, 04 Apr 2024 07:12:09 +0000
Message-ID: <301039.rc1551052994@nixpkgs.nixlore.dev>
In-Reply-To: <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1551052994
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -160,6 +160,10 @@ merging is handled.
>      may result in [precision loss](https://github.com/NixOS/nix/issues/5733).
>      :::
>  
> +`types.hex`
> +
> +:   A hexadecimal number.

It seems that there's a lot more to say, and maybe move it into the section with string-like types?
