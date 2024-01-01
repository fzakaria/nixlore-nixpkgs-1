From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskellPackages.{repa,hip}: Apply build fixes
Date: Mon, 01 Jan 2024 13:44:04 +0000
Message-ID: <276275.c1873334243@nixpkgs.nixlore.dev>
In-Reply-To: <276275@nixpkgs.nixlore.dev>
References: <276275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276275#issuecomment-1873334243
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we maybe do this via the "inherit trick" so that Nix does not silently override potential other repa overrides in the file?
