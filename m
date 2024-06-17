From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyfftw: remove
Date: Mon, 17 Jun 2024 10:55:46 +0000
Message-ID: <320488.c2173076420@nixpkgs.nixlore.dev>
In-Reply-To: <320488@nixpkgs.nixlore.dev>
References: <320488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320488#issuecomment-2173076420
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can remove it, since it is a leaf package without a maintainer

Done. The only issue is that it is used as an example in the documentation: https://github.com/NixOS/nixpkgs/blob/d3d409146dabaa9a6b769bf069a3eddf471a9714/doc/languages-frameworks/python.section.md?plain=1#L1085
