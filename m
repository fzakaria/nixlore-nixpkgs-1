From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqlgenc: 0.17.0 -> 0.18.0
Date: Sun, 04 Feb 2024 06:29:01 +0000
Message-ID: <286208.rc1477187092@nixpkgs.nixlore.dev>
In-Reply-To: <286208.patch.0ac0dbeb67df@nixpkgs.nixlore.dev>
References: <286208@nixpkgs.nixlore.dev> <286208.patch.0ac0dbeb67df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286208#discussion_r1477187092
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gqlgenc/default.nix b/pkgs/development/tools/gqlgenc/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.18.0";
>  
>    src = fetchFromGitHub {
>      owner = "yamashou";
>      repo = "gqlgenc";
>      rev = "v${version}";
> -    sha256 = "sha256-CkVPbMepkBpCeyRv30S6RTvBSe6BsJuit87x1S9GPMU=";
> +    sha256 = "sha256-KAUdddVjX1yQLSqnvSAoYPaLL8N8SOfR/gvQ5In4Z/Y=";

```suggestion
    hash = "sha256-KAUdddVjX1yQLSqnvSAoYPaLL8N8SOfR/gvQ5In4Z/Y=";
```
