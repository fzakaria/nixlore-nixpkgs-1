From: "MunsMan" <MunsMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.glance: "Server Stats" module is broken
Date: Thu, 03 Apr 2025 20:37:39 +0000
Message-ID: <391310.c2776865197@nixpkgs.nixlore.dev>
In-Reply-To: <391310@nixpkgs.nixlore.dev>
References: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310#issuecomment-2776865197
X-GitHub-Login: MunsMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for the confusion, I just checked the settings. While NixOS silently accepts my mistake with `subset` it replaced it with `all`.
Therefore, using `all` worked for me.
