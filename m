From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 00:40:08 +0000
Message-ID: <309980.rc1593245144@nixpkgs.nixlore.dev>
In-Reply-To: <309980.patch.d540e673f785@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.patch.d540e673f785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593245144
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "google-deepmind";
> +    repo = "dm_control";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = version;
```

https://github.com/NixOS/nixpkgs/blob/65d153261e9f006909d755d4c8e90058f34080c2/CONTRIBUTING.md?plain=1#L722-L736
