From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Tue, 18 Feb 2025 00:37:41 +0000
Message-ID: <381276.c2664284575@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2664284575
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you use [buildNpmPackage](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage) instead of adding to the nodePackages?
see: https://github.com/NixOS/nixpkgs/issues/229475
