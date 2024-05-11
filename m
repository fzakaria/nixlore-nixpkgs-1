From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waybar-0.10.2 - aarch64 with asahi
Date: Sat, 11 May 2024 11:26:17 +0000
Message-ID: <309639.c2105684010@nixpkgs.nixlore.dev>
In-Reply-To: <309639@nixpkgs.nixlore.dev>
References: <309639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309639#issuecomment-2105684010
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out what was causing the issue. It's indeed the nixos-apple-silicon which downgrades the wireplumber, the nixpkgs are okay https://github.com/tpwrules/nixos-apple-silicon/blob/main/apple-silicon-support/modules/sound/default.nix#L70
