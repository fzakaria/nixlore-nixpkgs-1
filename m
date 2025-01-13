From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.13.0-3.24577.4 -> 4.13.0-3.25051.1
Date: Mon, 13 Jan 2025 08:47:17 +0000
Message-ID: <372476.c2586512321@nixpkgs.nixlore.dev>
In-Reply-To: <372476@nixpkgs.nixlore.dev>
References: <372476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372476#issuecomment-2586512321
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I've tried to update _MsbuildVersion to 17.9.8, then to 17.11.9, and both attempts failed. Build crashes with missing namespaces in Microsoft.Build.

I ended up applying your patch directly (without MsbuildVersion changes) and it seems to compile and work fine. I've tested the basic functionality in Neovim.

see https://github.com/NixOS/nixpkgs/pull/373293
