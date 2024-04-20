From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages, rocmPackages_5
Date: Sat, 20 Apr 2024 22:55:15 +0000
Message-ID: <305641.c2067807887@nixpkgs.nixlore.dev>
In-Reply-To: <305641@nixpkgs.nixlore.dev>
References: <305641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305641#issuecomment-2067807887
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first recommendation we got from CMake was updating to 3.29.2, which has already been merged to staging:
https://github.com/NixOS/nixpkgs/pull/304111
