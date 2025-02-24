From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tectonic, tectonic-unwrapped, texpresso: fix build & clean up
Date: Mon, 24 Feb 2025 11:06:49 +0000
Message-ID: <384706.c2678090720@nixpkgs.nixlore.dev>
In-Reply-To: <384706@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706#issuecomment-2678090720
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rewrote parts of the `texpresso.tectonic` overrides and it seems to work now. `texpresso` should not be rebuilt by these changes; only the overriding logic is refactored.

**P.S.** I will postpone the re-format of texpresso/tectonic as it will obscure the patch.
