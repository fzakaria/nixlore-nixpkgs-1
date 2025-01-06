From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.py2bit: 0.3.0 -> 0.3.3
Date: Mon, 06 Jan 2025 09:22:55 +0000
Message-ID: <371196.rc1903896163@nixpkgs.nixlore.dev>
In-Reply-To: <371196.rc1903591808@nixpkgs.nixlore.dev>
References: <371196@nixpkgs.nixlore.dev> <371196.rc1903591808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371196#discussion_r1903896163
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py2bit/default.nix b/pkgs/development/python-modules/py2bit/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "py2bitTest/test.py" ];
> +

I think I'd rather ask upstream to keep publishing on PyPI.
