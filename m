From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mne-python: 1.8.0 -> 1.9.0; fix pname
Date: Sat, 18 Jan 2025 22:36:23 +0000
Message-ID: <370107.rc1921255635@nixpkgs.nixlore.dev>
In-Reply-To: <370107.patch.45d27a97a5fd@nixpkgs.nixlore.dev>
References: <370107@nixpkgs.nixlore.dev> <370107.patch.45d27a97a5fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370107#discussion_r1921255635
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix

Rename directory to mne, rename the attribute, create an alias.

Also, the homepage link is broken, please use https://github.com/mne-tools/mne-python and update the changelog URL.
