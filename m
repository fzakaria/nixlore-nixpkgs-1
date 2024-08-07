From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbclPackages.nyxt
Date: Wed, 07 Aug 2024 10:11:35 +0000
Message-ID: <332862.c2273114454@nixpkgs.nixlore.dev>
In-Reply-To: <332862@nixpkgs.nixlore.dev>
References: <332862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332862#issuecomment-2273114454
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm pity. What about `nyxt.override (x: { sbclPackages = sbcl_2_4_6.pkgs; })`
