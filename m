From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mobroute, Mobsql, Transito: init at 0.5.0
Date: Mon, 18 Nov 2024 13:52:09 +0000
Message-ID: <319598.rc1846626543@nixpkgs.nixlore.dev>
In-Reply-To: <319598.patch.5648f2935081@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev> <319598.patch.5648f2935081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598#discussion_r1846626543
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "transito";
> +    rev = "v${version}";
> +    hash = "sha256-EM7hnHZjchpRzjl+iCBeLqLcyZhIS2Tl9opDx/w7Dcw=";
> +  };
> +
> +  proxyVendor = true;
> +
> +  vendorHash = "sha256-8GLtZxn8q0VAmgs8fwqLNriKiRr2VjgvfFx9QdR4x5I=";

```suggestion
  vendorHash = "sha256-19vz7hsndGWYXgl/8I0P1pe3Kq+2GTUJMygk5ZW1lMY=";
```
