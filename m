From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: init at 1.4.0
Date: Wed, 13 Dec 2023 20:49:22 +0000
Message-ID: <273219.rc1425869721@nixpkgs.nixlore.dev>
In-Reply-To: <273219.patch.46e9f8243e02@nixpkgs.nixlore.dev>
References: <273219@nixpkgs.nixlore.dev> <273219.patch.46e9f8243e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273219#discussion_r1425869721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuxclocker/default.nix b/pkgs/applications/misc/tuxclocker/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "tuxclocker";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    fetchSubmodules = true;
> +    owner = "Lurkki14";
> +    repo = "tuxclocker";
> +    rev = "${finalAttrs.version}";

```suggestion
    owner = "Lurkki14";
    repo = "tuxclocker";
    fetchSubmodules = true;
    rev = "${finalAttrs.version}";
```
nit
