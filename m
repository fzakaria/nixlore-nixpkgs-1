From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graph-tool: 2.45 -> 2.65
Date: Sat, 25 May 2024 10:23:54 +0000
Message-ID: <314037.c2131190508@nixpkgs.nixlore.dev>
In-Reply-To: <314037@nixpkgs.nixlore.dev>
References: <314037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314037#issuecomment-2131190508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set `meta.broken = stdenv.isDarwin` in another commit. It fails the same as on 2.45, and I don't have a good idea what is wrong.
