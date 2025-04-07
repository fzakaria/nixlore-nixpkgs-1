From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: spurious and repeated `--target` warnings when building packages with ghc on macOS
Date: Mon, 07 Apr 2025 23:29:17 +0000
Message-ID: <389038.c2784854949@nixpkgs.nixlore.dev>
In-Reply-To: <389038@nixpkgs.nixlore.dev>
References: <389038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389038#issuecomment-2784854949
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly not, but I don't expect that to be the last case where the platform string doesn't match exactly what cc-wrapper expects and it would be nicer for people to be able to address the problem themselves (even temporarily) without us having to add more stdenv shenanigans for them (which we may not want to backport to the stable branch).
