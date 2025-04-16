From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boringssl: unstable-2024-09-20 -> 0.20250415.0
Date: Wed, 16 Apr 2025 22:06:20 +0000
Message-ID: <393230.c2810922409@nixpkgs.nixlore.dev>
In-Reply-To: <393230@nixpkgs.nixlore.dev>
References: <393230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393230#issuecomment-2810922409
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have been wrong already, but `version` must start with a digit as per [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning). It seems boringssl is now being tagged monthly-ish, is there a reason not to use the tags?
