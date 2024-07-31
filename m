From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: fix libdir path in pkgconfig file
Date: Wed, 31 Jul 2024 15:30:18 +0000
Message-ID: <331092.c2260799064@nixpkgs.nixlore.dev>
In-Reply-To: <331092@nixpkgs.nixlore.dev>
References: <331092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331092#issuecomment-2260799064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To many people did this wrong in cmake files that we just fail the build if this happens https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cm/cmake/check-pc-files-hook.sh
