From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.18.1 -> 4.19.0
Date: Wed, 11 Oct 2023 23:54:46 +0000
Message-ID: <260558.c1758709171@nixpkgs.nixlore.dev>
In-Reply-To: <260558@nixpkgs.nixlore.dev>
References: <260558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260558#issuecomment-1758709171
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this builds for x86_64 and for aarch64 via `pkgsCross.aarch64-multiplatform.rpm` (yay! it cross compiles now!). i haven't tested actually doing anything with it though.
