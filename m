From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 31 Mar 2025 20:48:44 +0000
Message-ID: <394444.c2767365068@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2767365068
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy only old packages that explicitly declare cmake_minimum_required < 3.5 are failing (2 of them so far), so it should be easy to workaround. Cacheable unity builds are important to speed up development, it would be also great to integrate it into nix packages to speed up constant rebuilds.
