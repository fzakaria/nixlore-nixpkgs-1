From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Fri, 05 Apr 2024 11:36:04 +0000
Message-ID: <300313.rc1553472913@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1553472913
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -452,8 +462,19 @@ let
>      let
>        outputs = attrs.outputs or [ "out" ];
>        hasOutput = out: builtins.elem out outputs;
> -    in
> -    {
> +    in {

Not sure, but afaicr format rules RFC requires `in` in a separate line.
