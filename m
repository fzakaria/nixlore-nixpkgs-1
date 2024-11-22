From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: resurrect cross compilation patch
Date: Fri, 22 Nov 2024 22:55:51 +0000
Message-ID: <357988.c2495045470@nixpkgs.nixlore.dev>
In-Reply-To: <357988@nixpkgs.nixlore.dev>
References: <357988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357988#issuecomment-2495045470
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

consider adding a test that covers cross compilation to make it less likely the patch gets dropped again? could just be `passthru.tests.cross = pkgsCross.aarch64-multiplatform.samba`
