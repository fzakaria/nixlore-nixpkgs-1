From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcuboot-imgtool: init at 1.10.0
Date: Tue, 31 Oct 2023 00:36:03 +0000
Message-ID: <264443.rc1376931008@nixpkgs.nixlore.dev>
In-Reply-To: <264443@nixpkgs.nixlore.dev>
References: <264443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264443#discussion_r1376931008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-A7NOdZNKw9lufEK2vK8Rzq9PRT98bybBfXJr0YMQS0A=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```

All python packages come with an update script by default.
