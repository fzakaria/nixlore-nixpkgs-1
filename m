From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:40:26 +0000
Message-ID: <268378.c1821813524@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1821813524
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should mention, we should probably not use ``python311.pkgs``.
This locks the derivation into that specific version, this is why I suggested using ``python3Packages``.
If there are incompatibilities, we can use ``python3Packages.pythonOlder`` and/or ``python3Packages.pythonAtleast``.
If we use @SomeoneSerge's derivation alternative, ~~we can also just put this into the python packages directory instead of this.~~ I just noticed, ``python-packages`` has it's own ``by-name`` directory now! That's much preferable.
