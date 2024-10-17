From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Thu, 17 Oct 2024 08:32:51 +0000
Message-ID: <349053.c2418906650@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2418906650
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that #349081 helped, but ig this package is still problematic for now and might break something again until the upstream issue is fixed or is somehow worked around in nixpkgs
