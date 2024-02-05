From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handheld-daemon: 1.1.0 -> 1.3.14
Date: Mon, 05 Feb 2024 18:51:05 +0000
Message-ID: <286472.c1927804304@nixpkgs.nixlore.dev>
In-Reply-To: <286472@nixpkgs.nixlore.dev>
References: <286472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286472#issuecomment-1927804304
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ryantm!

There's a new env variable that [still needs to be set and tested](https://github.com/NixOS/nixpkgs/pull/284928/files).

The latest versions of hhd also default to handling the power button, which I fear might conflict with [Jovian's](https://github.com/Jovian-Experiments/Jovian-NixOS) power button handling.  It can be disabled in `~/.config/hhd`.

I'm new to Nix.  Is it possible/accepted to write a file to the user's home directory during nixpkg installation?

If so, maybe we should have a NixOS-optimized default config and write it there.
