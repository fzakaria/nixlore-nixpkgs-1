From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-warp-time: init at 0.8.4
Date: Thu, 07 Nov 2024 20:21:25 +0000
Message-ID: <354046.c2463139743@nixpkgs.nixlore.dev>
In-Reply-To: <354046@nixpkgs.nixlore.dev>
References: <354046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354046#issuecomment-2463139743
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I'm still bothered by the Cargo + ZSTD issue. I tried to use the best artifact for this one too, and the package builds and runs correctly locally. The PR review even passes. It is only CI that later throws weird errors...

https://github.com/NixOS/nixpkgs/compare/e09d5d7a820c0cb3d0c38875096d0869169f0a11..5c9a71b2398b4cc71456e5b7515e48449b2c9a22

It isn't the end of the world, mostly my OCD is triggered. In my head ZIPs are only for Windows folks stuck decompressing archives with GUIs.
