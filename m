From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.2.6 -> 4.4.2
Date: Fri, 27 Sep 2024 23:36:50 +0000
Message-ID: <344914.c2380286311@nixpkgs.nixlore.dev>
In-Reply-To: <344914@nixpkgs.nixlore.dev>
References: <344914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344914#issuecomment-2380286311
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running a nixpkgs-review .python3.12-pyshark-0.6 takes > 1 hour to build and it is still building. It seems stuck in pytestCheckPhase (according to nix-output-monitor). I haven't investigated but seems like some test is stuck
