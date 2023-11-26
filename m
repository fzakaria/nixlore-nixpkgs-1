From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Sun, 26 Nov 2023 21:32:54 +0000
Message-ID: <270121.c1826903021@nixpkgs.nixlore.dev>
In-Reply-To: <270121@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#issuecomment-1826903021
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation should stay under the `pkgs/by-name/so/some-example/package.nix` hierarchy, as it is the preferred way of adding new packages to nixpkgs.
