From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: directly pass cargoRoot to fetcher
Date: Mon, 21 Apr 2025 06:01:27 +0000
Message-ID: <373541.c2817707750@nixpkgs.nixlore.dev>
In-Reply-To: <373541@nixpkgs.nixlore.dev>
References: <373541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373541#issuecomment-2817707750
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: should the docs follow the formatting rules, or can it stay in a format that's more readable (single-line)?

#397142 recently formatted all the nix code blocks in the docs using the RFC formatter, so the docs should follow the formatting rules (and you can run a formatter on the nix code blocks as is documented in the linked PR)
