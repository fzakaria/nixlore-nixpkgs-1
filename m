From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tnefparse: init at 1.4.0
Date: Mon, 31 Mar 2025 22:14:41 +0000
Message-ID: <394986.rc2021846527@nixpkgs.nixlore.dev>
In-Reply-To: <394986.patch.365f29bf5fed@nixpkgs.nixlore.dev>
References: <394986@nixpkgs.nixlore.dev> <394986.patch.365f29bf5fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394986#discussion_r2021846527
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tnefparse/default.nix b/pkgs/development/python-modules/tnefparse/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [ "tnefparse" ];
> +
> +  meta = {
> +    description = "TNEF decoding library written in python, without external dependencies";
> +    homepage = "https://github.com/koodaamo/tnefparse";
> +    changelog = "https://github.com/koodaamo/tnefparse/releases/tag/${version}";
> +    license = lib.licenses.lgpl3;

```suggestion
    license = lib.licenses.lgpl3Only;
```
