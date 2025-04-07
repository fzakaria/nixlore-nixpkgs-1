From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Mon, 07 Apr 2025 08:24:55 +0000
Message-ID: <396754.rc2030715051@nixpkgs.nixlore.dev>
In-Reply-To: <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2030715051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [ "colcon_core" ];
> +
> +  meta = with lib; {
> +    description = "Command line tool to build sets of software packages";
> +    homepage = "https://github.com/colcon/colcon-core";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ guelakais ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ guelakais ];
```
