From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.haskellPackages.hackage-security`
Date: Wed, 08 Jan 2025 20:30:51 +0000
Message-ID: <372146.c2578599344@nixpkgs.nixlore.dev>
In-Reply-To: <372146@nixpkgs.nixlore.dev>
References: <372146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372146#issuecomment-2578599344
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a long standing issue in lukko: https://github.com/haskellari/lukko/issues/15. Try whether https://github.com/NixOS/nixpkgs/pull/372218 fixes this issue for you.
