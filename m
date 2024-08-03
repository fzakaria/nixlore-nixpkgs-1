From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Sat, 03 Aug 2024 17:26:51 +0000
Message-ID: <264454.rc1702850601@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1702850601
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    substituteInPlace service/updates/main.go --replace 'DisableSoftwareAutoUpdate = false' 'DisableSoftwareAutoUpdate = true'
> +  '';
> +
> +  # integration tests require root access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A free and open-source application firewall that does the heavy lifting for you";

```suggestion
    description = "Free and open-source application firewall that does the heavy lifting for you";
```

*`meta.description` must: [...] Not start with the definite or an indefinite article.*

> https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
