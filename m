From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.textual: 0.72.0 -> 0.79.0
Date: Thu, 22 Aug 2024 23:05:33 +0000
Message-ID: <333360.c2305891982@nixpkgs.nixlore.dev>
In-Reply-To: <333360@nixpkgs.nixlore.dev>
References: <333360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333360#issuecomment-2305891982
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the [build failure](https://logs.ofborg.org/?key=nixos/nixpkgs.333360&attempt_id=2660e8f1-e1b9-4e3b-a151-1b47d073d621) strikes me as a concurrency issue, consider removing pytest-xdist
