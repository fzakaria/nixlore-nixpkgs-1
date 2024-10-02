From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-plugin-sdk: init at 9.1.1
Date: Wed, 02 Oct 2024 13:29:38 +0000
Message-ID: <345085.rc1784533644@nixpkgs.nixlore.dev>
In-Reply-To: <345085.patch.1c3477b1dce0@nixpkgs.nixlore.dev>
References: <345085@nixpkgs.nixlore.dev> <345085.patch.1c3477b1dce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345085#discussion_r1784533644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlassian-plugin-sdk/package.nix b/pkgs/by-name/at/atlassian-plugin-sdk/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  unpackPhase = "tar -xzf $src";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r ${pname}-${version}/* $out

```suggestion
    cp -r atlassian-plugin-sdk-${version}/* $out
```
