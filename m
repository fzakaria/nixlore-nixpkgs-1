From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-qrcode: init at 0.0.11
Date: Thu, 07 Nov 2024 10:20:25 +0000
Message-ID: <301273.rc1832424167@nixpkgs.nixlore.dev>
In-Reply-To: <301273.patch.c82191d848e7@nixpkgs.nixlore.dev>
References: <301273@nixpkgs.nixlore.dev> <301273.patch.c82191d848e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301273#discussion_r1832424167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    qrcode
> +    pillow
> +  ];
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
