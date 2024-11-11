From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Mon, 11 Nov 2024 13:01:45 +0000
Message-ID: <338373.rc1836638836@nixpkgs.nixlore.dev>
In-Reply-To: <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1836638836
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ++ [ pykeepass-cache ];
> +
> +  checkPhase = ''
> +    ${python3}/bin/python test/tests.py
> +  '';
> +
> +  meta = {
> +    description = "A secure hole for your passwords (KeePass CLI)";

```suggestion
    description = "KeePass CLI inspired by pass";
```
