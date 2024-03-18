From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Mon, 18 Mar 2024 12:45:51 +0000
Message-ID: <270460.c2003816720@nixpkgs.nixlore.dev>
In-Reply-To: <270460@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#issuecomment-2003816720
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reading some discussions about using `python3.pkgs` and it turns out it's not the best for spliced inputs. I am not sure if it would make any difference here, but I moved back to using `inherit (python3Packages)`, but put it into the `package.nix` file instead of `all-packages.nix`.
