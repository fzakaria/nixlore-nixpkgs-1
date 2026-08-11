From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 11 Aug 2026 14:28:22 +0000
Message-ID: <420575.c5254513785@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5254513785
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the `meta` attribute of https://github.com/NixOS/nix/pull/16285 as one piece of the puzzle only (and for that matter a puzzle piece that doesn't just fit into SBOM but also into `meta.timeout`).

It's meant to be picked up by tooling and combined with other data sources, including `buildInputs`, something for bad FODs that fetch locks, etc.
Each of those contributes relevant information.
