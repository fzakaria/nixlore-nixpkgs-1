From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 10 Jul 2024 19:24:34 +0000
Message-ID: <324693.rc1672827358@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.af205ce47a43@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.af205ce47a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1672827358
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    broken = true;

```suggestion
    broken = true;
```
The meta parameters have [order](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes).
`broken` is last. Reason for that is to avoid git conflicts, it's always last.
