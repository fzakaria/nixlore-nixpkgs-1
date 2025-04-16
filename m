From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numcodecs: 0.15.0 -> 0.15.1
Date: Wed, 16 Apr 2025 07:05:47 +0000
Message-ID: <396492.c2808599941@nixpkgs.nixlore.dev>
In-Reply-To: <396492@nixpkgs.nixlore.dev>
References: <396492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396492#issuecomment-2808599941
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so zarr 2.18.x is not compatible with numcodecs 0.16.0, so I only updated zarr 2.18 to 2.18.7 which includes no real code updates, but only stronger and more correct dependency restrictions. Should be good to go once CI is green.
