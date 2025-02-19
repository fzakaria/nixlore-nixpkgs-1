From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netexec
Date: Wed, 19 Feb 2025 12:35:14 +0000
Message-ID: <383232.c2668528358@nixpkgs.nixlore.dev>
In-Reply-To: <383232@nixpkgs.nixlore.dev>
References: <383232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383232#issuecomment-2668528358
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not actually a build failure of `netexec`, but of `python312Packages.asn1tools`.
It has already been fixed in https://github.com/NixOS/nixpkgs/commit/ec6a3fdebbea68f250ee716d363f87c0f3dde575, but your home-manager is probably still using a revision of nixpkgs where it wasn't fixed yet.
