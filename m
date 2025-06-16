From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mermaid-cli: 11.4.2 -> 11.4.3
Date: Mon, 16 Jun 2025 12:47:42 +0000
Message-ID: <417220.c2976529151@nixpkgs.nixlore.dev>
In-Reply-To: <417220@nixpkgs.nixlore.dev>
References: <417220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417220#issuecomment-2976529151
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Builds on Linux x64, works well.

`--version` returns 11.4.2, I reported it upstream https://github.com/mermaid-js/mermaid-cli/issues/918.

Btw. you do not strictly need updateScript to be picked up by r-ryantm, but I am unsure what the current policy is regarding adding updateScripts everywhere.
