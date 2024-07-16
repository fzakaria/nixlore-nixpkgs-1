From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Tue, 16 Jul 2024 19:47:01 +0000
Message-ID: <320060.c2231710235@nixpkgs.nixlore.dev>
In-Reply-To: <320060@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#issuecomment-2231710235
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the double build by introducing an `.npmrc` upstream so the right options are being used. So I'm changing this to a draft until this [pull](https://github.com/sysadminsmedia/homebox/pull/136) is merged.
