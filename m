From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Enable darwin builds for some packages depending on mesa
Date: Thu, 17 Oct 2024 03:57:33 +0000
Message-ID: <349186.c2418447009@nixpkgs.nixlore.dev>
In-Reply-To: <349186@nixpkgs.nixlore.dev>
References: <349186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349186#issuecomment-2418447009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure these should be depending on Mesa on macOS? Most likely they just want `libGL`. IIRC `cabal2nix` might fail to use the cross‐platform alias for some dependencies like `libglut`.
