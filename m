From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-qrcode: init at 0.0.11
Date: Tue, 23 Apr 2024 14:49:02 +0000
Message-ID: <301273.rc1576398758@nixpkgs.nixlore.dev>
In-Reply-To: <301273.patch.c82191d848e7@nixpkgs.nixlore.dev>
References: <301273@nixpkgs.nixlore.dev> <301273.patch.c82191d848e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301273#discussion_r1576398758
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # Can't use pythonImportsCheck since it calls some netbox specific modules
> +
> +  meta = with lib; {
> +    description = "NetBox Plugin for generate QR Codes";
> +    homepage = "https://github.com/netbox-community/netbox-qrcode";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ sinavir ];
```

maybe
