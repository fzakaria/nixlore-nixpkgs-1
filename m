From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.nvidia-container-toolkit.enable` doesn't work with Jetson devices
Date: Thu, 26 Sep 2024 21:57:49 +0000
Message-ID: <344729.c2378009957@nixpkgs.nixlore.dev>
In-Reply-To: <344729@nixpkgs.nixlore.dev>
References: <344729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344729#issuecomment-2378009957
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also recommend that we don't remove the currently deprecated enableNvidia options entirely until this issue is resolved, as jetpack-nixos uses the value of that option to determine if the CDI files need to be generated

Yes, we don’t have any immediate plans (read: not for 24.11 for sure) of removing them. We just notify users so that they are aware that CDI is a somewhat preferable option and hopefully at some point we will sunset the runtime wrappers. But not anytime soon.
