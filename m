From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: init at 3.9.5
Date: Thu, 31 Oct 2024 13:13:59 +0000
Message-ID: <312973.rc1824435229@nixpkgs.nixlore.dev>
In-Reply-To: <312973.patch.85ac13b7ef8e@nixpkgs.nixlore.dev>
References: <312973@nixpkgs.nixlore.dev> <312973.patch.85ac13b7ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312973#discussion_r1824435229
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "baidupcs-go";
> +  version = "3.9.5";
> +  src = fetchFromGitHub {
> +    owner = "qjfoidnh";
> +    repo = "BaiduPCS-Go";
> +    rev = "v${version}";
> +    fetchSubmodules = false;
> +    sha256 = "sha256-zNodRQzflOOB3hAeq4KbjRFlHQwknVy+4ucipUcoufY=";

```suggestion
    hash = "sha256-zNodRQzflOOB3hAeq4KbjRFlHQwknVy+4ucipUcoufY=";
```
