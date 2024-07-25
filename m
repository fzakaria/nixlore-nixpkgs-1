From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx-python: 3.11.7 -> 4.5.0
Date: Thu, 25 Jul 2024 11:03:42 +0000
Message-ID: <329874.rc1691260742@nixpkgs.nixlore.dev>
In-Reply-To: <329874.patch.d37488d44953@nixpkgs.nixlore.dev>
References: <329874@nixpkgs.nixlore.dev> <329874.patch.d37488d44953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329874#discussion_r1691260742
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyclonedx-python/default.nix b/pkgs/tools/misc/cyclonedx-python/default.nix
> @@ -1,65 +1,43 @@
> [...]
>    pyproject = true;
> 
>    src = fetchFromGitHub {
>      owner = "CycloneDX";
>      repo = "cyclonedx-python";
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-jU/0FkQCyph59TnEE+lckJXsU9whfvWp7dkdfzprYw8=";
> +    sha256 = "sha256-+XeMRREDX1+v+qOeYiHh7uhadfueYYOxspLY3q1NL6s=";

```suggestion
    hash = "sha256-+XeMRREDX1+v+qOeYiHh7uhadfueYYOxspLY3q1NL6s=";
```
