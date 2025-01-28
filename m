From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: set strictDeps and dontConfigure by default
Date: Tue, 28 Jan 2025 10:58:33 +0000
Message-ID: <377164.c2618665470@nixpkgs.nixlore.dev>
In-Reply-To: <377164@nixpkgs.nixlore.dev>
References: <377164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377164#issuecomment-2618665470
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I also include a `strictDeps = true` in this PR? That's also a more sane default.
