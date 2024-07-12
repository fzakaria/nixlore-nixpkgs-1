From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nodriver: init at 0.34
Date: Fri, 12 Jul 2024 06:06:07 +0000
Message-ID: <326242.rc1675362452@nixpkgs.nixlore.dev>
In-Reply-To: <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
References: <326242@nixpkgs.nixlore.dev> <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326242#discussion_r1675362452
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nodriver/default.nix b/pkgs/development/python-modules/nodriver/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [ "nodriver" ];
> +  # no tests in upstream
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/ultrafunkamsterdam/nodriver";
> +    changelog = "https://github.com/ultrafunkamsterdam/nodriver";

```suggestion
```
It seems that the upstream has no changelog.

Besides this, lgtm
