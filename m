From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Tue, 08 Sep 2026 07:59:12 +0000
Message-ID: <403243.c5581425848@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-5581425848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First, I don't think it make much sense to co-mingles two distinct software (totally different codebases) in one package.

It's the common pattern in Nixpkgs.
https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/applications/networking/browsers/firefox-bin/default.nix#L159

I haven't seen binary package with just support for a single platform when upstream clearly provides builds for more than one platform.
