From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20250603 -> 2025.20250703
Date: Mon, 07 Jul 2025 23:35:46 +0000
Message-ID: <422381.c3046831664@nixpkgs.nixlore.dev>
In-Reply-To: <422381@nixpkgs.nixlore.dev>
References: <422381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422381#issuecomment-3046831664
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR coincidentally also fixes a [very peculiar bug](https://tex.stackexchange.com/q/745743/220899) that makes `\pageref{LastPage}` give you gems like "page 7 of 6" ([ctan announcement](https://ctan.org/ctan-ann/id/cbc632ce5a62a871@hogwart))

I'm not giving a github review because I'm not qualified enough in nix or LaTeX for it to be meaningful, but for this tiny specific part of it, I approve :D
