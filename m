From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 23:57:27 +0000
Message-ID: <268378.c1821878580@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1821878580
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pythonXPackages`

I think it would make sense to stick to the less ambitious `buildPythonApplication` instead. These projects do not come in composable python modules (the `__file__`/`sys.path` crimes and generic top-level names)

> `python311.pkgs` vs `python3Packages`

Also note that `pythonXPackages` is preferable to `pythonX.pkgs` because it doesn't break splicing. The python section of the nixpkgs manual has recently been updated to reflect that
