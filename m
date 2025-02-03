From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pwndbg: 2024.08.29 -> 2025.01.20
Date: Mon, 03 Feb 2025 07:15:33 +0000
Message-ID: <378073.c2630146408@nixpkgs.nixlore.dev>
In-Reply-To: <378073@nixpkgs.nixlore.dev>
References: <378073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378073#issuecomment-2630146408
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm planning to remove the package instead, as there's an upstream flake, and packaging it in nixpkgs requires a ton of version-overrides for all their dependencies (e.g. unicorn).
