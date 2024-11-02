From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyflipper: init at unstable 2024-04-15
Date: Sat, 02 Nov 2024 13:24:28 +0000
Message-ID: <343729.rc1826568734@nixpkgs.nixlore.dev>
In-Reply-To: <343729.patch.7025e30f43c1@nixpkgs.nixlore.dev>
References: <343729@nixpkgs.nixlore.dev> <343729.patch.7025e30f43c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343729#discussion_r1826568734
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyflipper/default.nix b/pkgs/development/python-modules/pyflipper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "pyflipper"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Flipper Zero Python CLI Wrapper";
> +    homepage = "https://github.com/wh00hw/pyFlipper";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ siraben ];

```suggestion
  meta = {
    description = "Flipper Zero Python CLI Wrapper";
    homepage = "https://github.com/wh00hw/pyFlipper";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ siraben ];
```
