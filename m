From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Use top-level ports in config check when needed
Date: Tue, 02 Jan 2024 10:31:08 +0000
Message-ID: <275633.c1873850975@nixpkgs.nixlore.dev>
In-Reply-To: <275633@nixpkgs.nixlore.dev>
References: <275633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275633#issuecomment-1873850975
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure!
I usually just do `nix-build nixos/tests/openssh.nix`.
In a few cases that's unfortunately not possible, then you'll need to do something like `nix-build -A nixosTests.<test-name>.` (I recommend shell-completion for that).
