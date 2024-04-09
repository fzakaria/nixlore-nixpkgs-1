From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: reference 32-bit binaries only if multiArch
Date: Tue, 09 Apr 2024 13:17:08 +0000
Message-ID: <302172.c2045159880@nixpkgs.nixlore.dev>
In-Reply-To: <302172@nixpkgs.nixlore.dev>
References: <302172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302172#issuecomment-2045159880
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it appears it was just the comment but somehow nix-diff showed a bunch of other differences including a change of mirror list?

I don't have time to investigate but steam works and this evals to the same on x86_64-linux modulo comment.
