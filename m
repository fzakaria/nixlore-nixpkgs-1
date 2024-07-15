From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare: fix python 3.12 compatibility, use pkgs.callPackage
Date: Mon, 15 Jul 2024 13:04:13 +0000
Message-ID: <326049.c2228458355@nixpkgs.nixlore.dev>
In-Reply-To: <326049@nixpkgs.nixlore.dev>
References: <326049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326049#issuecomment-2228458355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In essence it does still the same thing, fix the build but instead of creating another package that we later need to upgrade again, we can keep the current python version.
