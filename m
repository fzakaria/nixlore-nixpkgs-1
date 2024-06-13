From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord withVencord override not working
Date: Thu, 13 Jun 2024 16:54:02 +0000
Message-ID: <318608.c2166245389@nixpkgs.nixlore.dev>
In-Reply-To: <318608@nixpkgs.nixlore.dev>
References: <318608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318608#issuecomment-2166245389
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I know I've set up right the unstable in my flake:

That could still be a `nixos-unstable` locked before the fix.

When was the last time you updated that Nixpkgs input in your flake lockfile, and/or what commit is listed in the lockfile entry for Nixpkgs?
