From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild list-generations` fails with exit code 141
Date: Sat, 10 Aug 2024 20:42:42 +0000
Message-ID: <333734.c2282272865@nixpkgs.nixlore.dev>
In-Reply-To: <333734@nixpkgs.nixlore.dev>
References: <333734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333734#issuecomment-2282272865
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To show that this is the issue, you can run `sudo PAGER=cat nixos-rebuild list-generations` which works as expected
