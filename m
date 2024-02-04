From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fits-cloudctl: 0.12.13 -> 0.12.16
Date: Sun, 04 Feb 2024 06:29:31 +0000
Message-ID: <286207.rc1477187133@nixpkgs.nixlore.dev>
In-Reply-To: <286207.patch.af8375bb3b61@nixpkgs.nixlore.dev>
References: <286207@nixpkgs.nixlore.dev> <286207.patch.af8375bb3b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286207#discussion_r1477187133
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fits-cloudctl/default.nix b/pkgs/tools/admin/fits-cloudctl/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +  version = "0.12.16";
>  
>    src = fetchFromGitHub {
>      owner = "fi-ts";
>      repo = "cloudctl";
>      rev = "v${version}";
> -    sha256 = "sha256-Vb7jBgk052WBnlUgS5lVooi/bY49rRqCWbOO4cPkPx4=";
> +    sha256 = "sha256-5Uf4glKRbxlC7ZdBW51Ter9SBt5rwas+eD4KYWOqPss=";

```suggestion
    hash = "sha256-5Uf4glKRbxlC7ZdBW51Ter9SBt5rwas+eD4KYWOqPss=";
```
