From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.16.0 -> 0.17.0
Date: Thu, 02 May 2024 11:58:01 +0000
Message-ID: <308433.c2090319775@nixpkgs.nixlore.dev>
In-Reply-To: <308433@nixpkgs.nixlore.dev>
References: <308433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308433#issuecomment-2090319775
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was apparently a test failure for aarch64-linux, which is strange. I'll try to file it upstream. I suspect it's a flake of some kind: https://logs.ofborg.org/?key=nixos/nixpkgs.308433&attempt_id=72767adf-0437-4f07-a7c5-9fb4b0a4d1e2
