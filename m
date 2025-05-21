From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ddddocr: init at 1.5.6
Date: Wed, 21 May 2025 12:06:40 +0000
Message-ID: <409264.rc2100120460@nixpkgs.nixlore.dev>
In-Reply-To: <409264.patch.554f4383d90e@nixpkgs.nixlore.dev>
References: <409264@nixpkgs.nixlore.dev> <409264.patch.554f4383d90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2100120460
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ddddocr/default.nix b/pkgs/development/python-modules/ddddocr/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    numpy
> +    onnxruntime
> +    pillow
> +    opencv-python-headless
> +  ];
> +

add import check and pytestCheckHook
