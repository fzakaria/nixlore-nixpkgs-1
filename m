From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 25 May 2025 18:21:25 +0000
Message-ID: <410846.rc2106272473@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.14918d8f887b@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.14918d8f887b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2106272473
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libusb1
> +    importlib-resources
> +  ];
> +
> +  pythonImportsCheck = [
> +    "libusb_package"
> +  ];
> +

Add pytestCheckHook?
