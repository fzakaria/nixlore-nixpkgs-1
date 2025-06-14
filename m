From: "hackrdotsh" <hackrdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Sat, 14 Jun 2025 02:12:19 +0000
Message-ID: <413785.c2972127146@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2972127146
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with these changes - we still install it as per usual via pkgs.code-cursor and nothing much else changes except we get better performance and the ability to open /etc/nixos using cursor + fhs cursor, right?
