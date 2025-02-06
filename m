From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.11] matomo: refactor
Date: Thu, 06 Feb 2025 20:13:18 +0000
Message-ID: <379079.c2640899351@nixpkgs.nixlore.dev>
In-Reply-To: <379079@nixpkgs.nixlore.dev>
References: <379079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379079#issuecomment-2640899351
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-vet isn't happy with the workaround I use to allow both automatic backports and keep the package names of 24.11. Any suggestions? :')

The answer was given by https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions (which suggests the `inherit` workaround for multi-version package scenarios).

Edit: well, that only applies to packages with version suffixes, not `matomo` (no suffix), it seems 🫠
