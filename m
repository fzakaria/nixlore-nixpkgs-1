From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.4.21 -> 15.4.22, teleport_16: 16.4.6 -> 16.4.8, teleport_17: init at 17.0.1
Date: Fri, 22 Nov 2024 14:25:01 +0000
Message-ID: <358048.r2454581597@nixpkgs.nixlore.dev>
In-Reply-To: <358048@nixpkgs.nixlore.dev>
References: <358048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358048#pullrequestreview-2454581597
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR.

Please make v17 the default as described. Afterwards, please also add an explicit test for v16 to `nixos/tests/teleport.nix`. v17 will be tested automatically, since the test has a case with the default `pkgs.teleport`.
