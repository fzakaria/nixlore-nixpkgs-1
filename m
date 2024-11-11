From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python312Packages.pyhanko`
Date: Mon, 11 Nov 2024 09:30:08 +0000
Message-ID: <355162.c2467652293@nixpkgs.nixlore.dev>
In-Reply-To: <355162@nixpkgs.nixlore.dev>
References: <355162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355162#issuecomment-2467652293
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looks like https://github.com/MatthiasValvekens/certomancer/issues/12 needs to be done first https://github.com/NixOS/nixpkgs/blob/c598a008a26b9d9088436f5818340cfcdaa1bf6a/pkgs/development/python-modules/certomancer/default.nix#L36-L37
