From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: f3d unstabe broken
Date: Sat, 21 Oct 2023 02:08:44 +0000
Message-ID: <262328.c1773605921@nixpkgs.nixlore.dev>
In-Reply-To: <262328@nixpkgs.nixlore.dev>
References: <262328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262328#issuecomment-1773605921
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect`, the 2.1.0 -> 2.2.1 update produced this breakage, but it's not immediately clear why.
