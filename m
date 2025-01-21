From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lune: use new darwin sdk pattern, fix x86_64-darwin build
Date: Tue, 21 Jan 2025 21:16:22 +0000
Message-ID: <375508.c2605756087@nixpkgs.nixlore.dev>
In-Reply-To: <375508@nixpkgs.nixlore.dev>
References: <375508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375508#issuecomment-2605756087
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 builds for me with `nix-build -A lune --system x86_64-darwin` on my darwin aarch64 machine! Removed the line setting it as `broken` entirely.
