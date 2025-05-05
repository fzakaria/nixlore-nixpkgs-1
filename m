From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Mon, 05 May 2025 01:21:02 +0000
Message-ID: <403725.rc2072767435@nixpkgs.nixlore.dev>
In-Reply-To: <403725.patch.a32bcc1665ad@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev> <403725.patch.a32bcc1665ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#discussion_r2072767435
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
> @@ -78,6 +90,15 @@ buildPythonPackage rec {
>      "test_plotting_scalebars"
>      # tries to write a datetime object to hdf5, which fails:
>      "test_hitachi_basic"
> +    # flaky

~~since we have urls to bug reports upstream, it would make sense to link to them here so that we know when to clean up skips.~~ Nevermind, I misinterpreted what we have. It's just vibes in comments. :)
