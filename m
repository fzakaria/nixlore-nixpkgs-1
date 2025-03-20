From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryubing: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks on aarch64-darwin
Date: Thu, 20 Mar 2025 09:14:36 +0000
Message-ID: <391360.c2739683573@nixpkgs.nixlore.dev>
In-Reply-To: <391360@nixpkgs.nixlore.dev>
References: <391360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391360#issuecomment-2739683573
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll open a PR removing the symlink for darwin. If it doesn't run properly we might need to link to the `.dylib` file for darwin instead.
