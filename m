From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvmPackages_{12,13,14,15,16,17,18,git}.libclang: Build libclang.a
Date: Mon, 03 Jun 2024 02:45:26 +0000
Message-ID: <316785.c2144179229@nixpkgs.nixlore.dev>
In-Reply-To: <316785@nixpkgs.nixlore.dev>
References: <316785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316785#issuecomment-2144179229
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this should be optional by using pkgsStatic, it has the downside of  making everything else statically linked.
