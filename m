From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Wed, 30 Oct 2024 02:48:47 +0000
Message-ID: <327836.c2445713404@nixpkgs.nixlore.dev>
In-Reply-To: <327836@nixpkgs.nixlore.dev>
References: <327836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327836#issuecomment-2445713404
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately swift still failed to build on hydra as of current staging-next https://hydra.nixos.org/job/nixpkgs/staging-next/swiftPackages.swift-unwrapped.aarch64-darwin/all

I've just noticed that the [weird hydra darwin timeouts ](https://github.com/NixOS/nixpkgs/issues/337805) and the swift build failure happened to begin about the same time, both built fine at 2024-05-21, but failed after that.

https://hydra.nixos.org/job/nixpkgs/trunk/SDL_sound.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/swiftPackages.swift-unwrapped.aarch64-darwin/all

Are there some configuration changes in hydra around 2024-06 that cause all this?
