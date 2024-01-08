From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goa: 3.14.1 -> 3.14.4
Date: Mon, 08 Jan 2024 12:05:36 +0000
Message-ID: <279567.rc1444517601@nixpkgs.nixlore.dev>
In-Reply-To: <279567.patch.370cda8344a6@nixpkgs.nixlore.dev>
References: <279567@nixpkgs.nixlore.dev> <279567.patch.370cda8344a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279567#discussion_r1444517601
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/goa/default.nix b/pkgs/development/tools/goa/default.nix
> @@ -5,15 +5,15 @@
> [...]
> +  version = "3.14.4";
>  
>    src = fetchFromGitHub {
>      owner = "goadesign";
>      repo = "goa";
>      rev = "v${version}";
> -    sha256 = "sha256-acF9y0EHjALB+h/mf96MfCUlSTvp3QdhwEbu3gBA/y4=";
> +    sha256 = "sha256-BwXO03q/vG6DWon0jhGNYckF8DHzaN9RtrX452VC6ls=";

```suggestion
    hash = "sha256-BwXO03q/vG6DWon0jhGNYckF8DHzaN9RtrX452VC6ls=";
```
