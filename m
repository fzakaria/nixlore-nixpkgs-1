From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: 2024-01-28T22-35-53Z -> 2024-01-31T20-20-33Z
Date: Sun, 04 Feb 2024 06:28:01 +0000
Message-ID: <286211.rc1477187027@nixpkgs.nixlore.dev>
In-Reply-To: <286211.patch.9cb56d620abc@nixpkgs.nixlore.dev>
References: <286211@nixpkgs.nixlore.dev> <286211.patch.9cb56d620abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286211#discussion_r1477187027
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -21,13 +21,13 @@ let
> [...]
> +  version = "2024-01-31T20-20-33Z";
>  
>    src = fetchFromGitHub {
>      owner = "minio";
>      repo = "minio";
>      rev = "RELEASE.${version}";
> -    sha256 = "sha256-FI+YVpl8BeY2GbMrjUCLkXARLqeU3qwqbnFU6iZPRG8=";
> +    sha256 = "sha256-cQqgLjUGjLGV9o1asMbZrmGZ2FPB0/08JaoYW6hgDPE=";

```suggestion
    hash = "sha256-cQqgLjUGjLGV9o1asMbZrmGZ2FPB0/08JaoYW6hgDPE=";
```
