From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_9_0: init at 9.0+rc1
Date: Sun, 26 Jan 2025 07:23:09 +0000
Message-ID: <376739.c2614252417@nixpkgs.nixlore.dev>
In-Reply-To: <376739@nixpkgs.nixlore.dev>
References: <376739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376739#issuecomment-2614252417
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl CI green both here and on https://github.com/coq-community/coq-nix-toolbox/pull/317 (the three red jobs are tests for older Coq 8.16 and 8.17 that I removed).
This is a first quick port for packets that mostly keep compiling with the coqc shim for Rocq 9.0. I'll do the actual Rocq package in a further PR.
