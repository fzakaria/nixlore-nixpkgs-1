From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manga-ocr: 0.1.13 -> 0.1.14
Date: Sat, 25 Jan 2025 06:47:05 +0000
Message-ID: <370137.c2613813673@nixpkgs.nixlore.dev>
In-Reply-To: <370137@nixpkgs.nixlore.dev>
References: <370137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370137#issuecomment-2613813673
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate the review!

I made both the changes you suggest since they're both trivial enough it seems fine to just stick em in the version bump commit too.

I verified the `mainProgram` change worked via `nix run '.#python3Packages.manga-ocr'`, and the changelog link also seems correct now
