From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: make symlinkJoin support pname+version alone
Date: Sat, 28 Sep 2024 00:50:58 +0000
Message-ID: <344645.c2380324862@nixpkgs.nixlore.dev>
In-Reply-To: <344645@nixpkgs.nixlore.dev>
References: <344645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344645#issuecomment-2380324862
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem to achieve the intended hardening (2 and 3), but the breakage is massive and I assume the eval times will increase, especially in nixos.
