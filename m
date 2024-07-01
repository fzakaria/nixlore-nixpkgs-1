From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Mon, 01 Jul 2024 04:54:20 +0000
Message-ID: <288691.c2199231704@nixpkgs.nixlore.dev>
In-Reply-To: <288691@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#issuecomment-2199231704
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think we're good to go. Everything that should be marked as broken is now marked as broken. I also switched to using `pname` as opposed to `name` for the `akkuPackages` @nagy @wegank, and changed where the overrides were applied
