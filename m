From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python3Packages.js2py: remove usage in other packages
Date: Sat, 26 Oct 2024 20:33:28 +0000
Message-ID: <351479.c2439728773@nixpkgs.nixlore.dev>
In-Reply-To: <351479@nixpkgs.nixlore.dev>
References: <351479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351479#issuecomment-2439728773
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is acceptable as-is for a release, given that this removes a package (a breaking change). Maybe we should just remove the uses of the package, but leave the package intact?

c.f. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
