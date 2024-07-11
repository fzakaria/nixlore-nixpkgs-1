From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nodriver: init at 0.34
Date: Thu, 11 Jul 2024 07:33:07 +0000
Message-ID: <326242.rc1673546670@nixpkgs.nixlore.dev>
In-Reply-To: <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
References: <326242@nixpkgs.nixlore.dev> <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326242#discussion_r1673546670
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nodriver/default.nix b/pkgs/development/python-modules/nodriver/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [
> +    "nodriver"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ultrafunkamsterdam/nodriver";
> +    changelog = "https://github.com/ultrafunkamsterdam/nodriver";
> +    license = licenses.agpl3Only;

```suggestion
    license = licenses.agpl3Only;
    description = "Web automation framework which can bypass bot detection";
```
