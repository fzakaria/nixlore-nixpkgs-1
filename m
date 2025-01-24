From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manga-ocr: 0.1.13 -> 0.1.14
Date: Fri, 24 Jan 2025 17:49:24 +0000
Message-ID: <370137.r2573239733@nixpkgs.nixlore.dev>
In-Reply-To: <370137@nixpkgs.nixlore.dev>
References: <370137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370137#pullrequestreview-2573239733
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, version bump looks!

Some improvements that are not that related to this PR:

- changelog link 404s (to test it `nix eval .#python312Packages.manga-ocr.meta.changelog`). Please use either `v${version}` or `${tag}` there.
- you could add `meta.mainProgram`
