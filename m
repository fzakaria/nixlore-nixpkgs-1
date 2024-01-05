From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] provide dbus session to FHS privateTmp
Date: Fri, 05 Jan 2024 09:23:01 +0000
Message-ID: <278696.c1878363526@nixpkgs.nixlore.dev>
In-Reply-To: <278696@nixpkgs.nixlore.dev>
References: <278696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278696#issuecomment-1878363526
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather base it on the environment variable used to find the bus, rather than everything of a particular form in `/tmp`. It's more robust when some other system uses a different naming scheme in `/tmp` for the same thing, and also doesn't bind mount unnecessary things.
> 
> Also, can you change the commit message and PR title to something starting with `buildFHSEnv: `, as described [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).

I tried for a bit but I am running into syntax errors from `nixos-rebuild` when trying to use common `bash` features.

I don't have time for this and will just close it. We have a fix already anyway (disabling the privateTmp).
