From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024.20241027 -> 2024.20241210
Date: Wed, 11 Dec 2024 08:55:54 +0000
Message-ID: <363301.c2535226516@nixpkgs.nixlore.dev>
In-Reply-To: <363301@nixpkgs.nixlore.dev>
References: <363301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363301#issuecomment-2535226516
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JarvisCraft you must change the hash of asymptote in `bin.nix` since TeX Live updated it from 2.92 to 2.94. The tests will fail otherwise. (Also note that the PR name quotes 10 Dec but the commits use 8 Dec.)
