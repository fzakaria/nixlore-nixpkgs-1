From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.textual: 2.1.2 -> 3.1.0
Date: Sun, 13 Apr 2025 08:34:24 +0000
Message-ID: <398096.c2799860103@nixpkgs.nixlore.dev>
In-Reply-To: <398096@nixpkgs.nixlore.dev>
References: <398096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398096#issuecomment-2799860103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I completely forgot about the other PR.
I tried to package `tree-sitter-sql` but it was indeed not trivial. Even the Pypi archive didn't ship the `tree_sitter/tree_sitter.h` headers.
