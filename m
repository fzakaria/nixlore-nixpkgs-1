From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Fri, 03 May 2024 07:41:34 +0000
Message-ID: <308666.c2092476285@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2092476285
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Yeshey and thanks for reporting this!

The `wrapGAppsHook` is [already there](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/on/onedriver/package.nix) although it is only available in the `unstable` channel for now, can you please test if the derivation from nixpkgs-unstable works for you? If not, I will add the missing dependency and make a PR asap :)

As for the GIO_EXTRA_MODULES variable I am not sure there is something I can do at the derivation level.
