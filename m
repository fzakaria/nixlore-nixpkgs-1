From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thrift: 0.18.1 -> 0.20.0
Date: Sat, 27 Jul 2024 10:04:10 +0000
Message-ID: <296770.c2254099928@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770#issuecomment-2254099928
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had to run nixfmt-rfc-style on the pkgs/by-name/th/thrift/package.nix
Otherwise the pipeline will fail, see #326407
