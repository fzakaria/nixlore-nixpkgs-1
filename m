From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx_0_12_0_alpha_1: 0.12.0-alpha.1 -> 0.15.0
Date: Tue, 15 Jul 2025 11:49:16 +0000
Message-ID: <425316.c3073297711@nixpkgs.nixlore.dev>
In-Reply-To: <425316@nixpkgs.nixlore.dev>
References: <425316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425316#issuecomment-3073297711
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatives:
- Don't expose the pins as attributes at all, only use them via `buildPgrxExtension`.
- Split these into different files and add the `# nixpkgs-update: no auto update` comment to the one with the pins.
- Tack a no-op updateScript onto the pins (not sure whether that works)
