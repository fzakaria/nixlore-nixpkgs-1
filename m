From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add adafruit board toolkit
Date: Fri, 08 Nov 2024 13:21:47 +0000
Message-ID: <353849.rc1834399472@nixpkgs.nixlore.dev>
In-Reply-To: <353849.patch.f0fa6364de59@nixpkgs.nixlore.dev>
References: <353849@nixpkgs.nixlore.dev> <353849.patch.f0fa6364de59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353849#discussion_r1834399472
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-board-toolkit/default.nix b/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  build-system = [
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    pyserial
> +  ];
> +

```suggestion
  pythonImportsCheck = [ "adafruit_board_toolkit" ];
```
