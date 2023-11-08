From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `gitlab-ci-local`
Date: Wed, 08 Nov 2023 10:36:09 +0000
Message-ID: <266130.c1801586439@nixpkgs.nixlore.dev>
In-Reply-To: <266130@nixpkgs.nixlore.dev>
References: <266130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266130#issuecomment-1801586439
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

personal take but these projects are doomed to fail. Either install a true local gitlab or make it such that you spend a minimal amount of time in CI (and nix is great for that, just launch nix with eventually `sops  exec-env` to get access to your secrets (or similar tools like https://github.com/PierreBeucher/novops).
