From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.10 -> 1.3.11
Date: Fri, 06 Sep 2024 06:54:36 +0000
Message-ID: <339740.c2333372307@nixpkgs.nixlore.dev>
In-Reply-To: <339740@nixpkgs.nixlore.dev>
References: <339740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339740#issuecomment-2333372307
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir , is `osmnx` Darwin build failure related to this PR ?

No, it fails since python3Packages.rtree is broken on darwin.
