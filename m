From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 17:49:34 +0000
Message-ID: <350296.rc1811149101@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811149101
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kcgi/default.nix b/pkgs/development/web/kcgi/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
>      rev = "VERSION_${underscoreVersion}";
>      sha256 = "0ha6r7bcgf6pcn5gbd2sl7835givhda1jql49c232f1iair1yqyp";
>    };
> -  patchPhase = ''substituteInPlace configure \
> -    --replace /usr/local /
> +  patchPhase = ''
> +    substituteInPlace configure --replace /usr/local /

Might be a bit cleaner to keep it split on two lines.

```suggestion
    substituteInPlace configure \
      --replace /usr/local /
```
