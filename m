From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] star: rename to `rna-star`
Date: Fri, 04 Jul 2025 15:41:29 +0000
Message-ID: <422265.c3036731282@nixpkgs.nixlore.dev>
In-Reply-To: <422265@nixpkgs.nixlore.dev>
References: <422265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422265#issuecomment-3036731282
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> domain of applicability

What do you mean by that? We don't name firefox as browser-firefox, and telegram as messenger-telegram, as we don't have that kind of convention.

Repology is just a tool, not a source of truth (unlike e.g. spdx or SBOM vendor names). It can choose whatever strategies to deal with naming clash, and we can choose our own. It just happens to be a good update source, so we make it the default. If it doesn't work (in many cases, such as other distributions don't package it), just specify `updateScript`.
