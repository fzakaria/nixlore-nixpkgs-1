From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Mon, 11 Nov 2024 07:19:20 +0000
Message-ID: <310975.rc1836058689@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1836058689
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtwidgets/default.nix b/pkgs/development/python-modules/qtwidgets/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dependencies = [ pyqt5 ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Custom widget library for PyQt5 and PySide2 (Qt for Python). Free to use in your own applications.";
> +    homepage = "https://github.com/pythonguis/python-qtwidgets";
> +    license = with lib.licenses; [ mit ];

```suggestion
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ xyven1 ];
```
