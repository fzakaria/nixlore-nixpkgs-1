From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Tue, 16 Jul 2024 11:48:12 +0000
Message-ID: <327037.rc1679250537@nixpkgs.nixlore.dev>
In-Reply-To: <327037.patch.6be4dbd223c2@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev> <327037.patch.6be4dbd223c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#discussion_r1679250537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/stp/default.nix b/pkgs/applications/science/logic/stp/default.nix
> @@ -1,21 +1,39 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "stp";
> -    repo = "stp";
> -    rev    = version;
> -    sha256 = "1yg2v4wmswh1sigk47drwsxyayr472mf4i47lqmlcgn9hhbx1q87";
> +    repo  = "stp";
> +    rev   = version;
> +    hash  = "sha256-B+HQF4TJPkYrpodE4qo4JHvlu+a5HTJf1AFyXTnZ4vk=";

```suggestion
    repo = "stp";
    rev = version;
    hash = "sha256-B+HQF4TJPkYrpodE4qo4JHvlu+a5HTJf1AFyXTnZ4vk=";
```
we don't need to allign that
