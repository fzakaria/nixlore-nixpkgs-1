From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: clean up derivation
Date: Thu, 14 Mar 2024 12:31:12 +0000
Message-ID: <295856.c1997345690@nixpkgs.nixlore.dev>
In-Reply-To: <295856@nixpkgs.nixlore.dev>
References: <295856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295856#issuecomment-1997345690
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the failures are because Swift, which currently fails to build, is required to build one of the dependencies.
