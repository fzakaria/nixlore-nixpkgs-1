From: "YanniPapandreou" <YanniPapandreou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.{textual,textual-dev}: fix build, python312Packages.textual-serve: init at 1.1.1
Date: Fri, 14 Feb 2025 00:51:36 +0000
Message-ID: <381030.c2658016170@nixpkgs.nixlore.dev>
In-Reply-To: <381030@nixpkgs.nixlore.dev>
References: <381030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381030#issuecomment-2658016170
X-GitHub-Login: YanniPapandreou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @YanniPapandreou There was a big python update recently (https://github.com/NixOS/nixpkgs/pull/375144) that introduced a lot of breakages. That was merged to staging and that was merged to master in https://github.com/NixOS/nixpkgs/pull/377253 at Feb 6 and a few days later propagated to nixos-unstable. Specifically updating `pytest-asyncio` (https://github.com/NixOS/nixpkgs/commit/e7e5cb87912505e13a5aa0125ca13267d7ffeaa3) broke textual, upstream issue is at https://github.com/Textualize/textual/issues/5511. 

Ahh that's good to know, thanks @gepbird! Thanks both for fixing this @GaetanLepage :)
