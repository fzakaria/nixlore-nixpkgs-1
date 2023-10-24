From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.17 -> 8.20
Date: Tue, 24 Oct 2023 08:48:11 +0000
Message-ID: <263014.c1776786315@nixpkgs.nixlore.dev>
In-Reply-To: <263014@nixpkgs.nixlore.dev>
References: <263014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263014#issuecomment-1776786315
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because it assumes that staging's version is inherited, but it isn't anymore due to #259726.
