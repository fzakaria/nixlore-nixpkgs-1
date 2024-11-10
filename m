From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Sun, 10 Nov 2024 20:11:12 +0000
Message-ID: <310975.rc1835772449@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1835772449
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtwidgets/default.nix b/pkgs/development/python-modules/qtwidgets/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-cWig3Hfv+v4w1pJQSQoLTOp2zD8U1F/IoMbyuNLtle8=";
> +  };
> +
> +  build-inputs = [setuptools-scm];
> +
> +  dependencies = [pyqt5];
> +
> +  doCheck = false;

missing meta
