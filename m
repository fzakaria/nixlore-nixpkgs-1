From: "pkel" <pkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2023.10.0 -> 2024.1.5
Date: Sat, 09 Mar 2024 21:15:33 +0000
Message-ID: <286467.c1986982631@nixpkgs.nixlore.dev>
In-Reply-To: <286467@nixpkgs.nixlore.dev>
References: <286467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286467#issuecomment-1986982631
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloudflared tunnel stopped working for me with the cloudflared version 2023.10.0 of `nixos-23.11`. Is it safe to `backport-23.11` this update?

Cherry picking this onto `nixos-23.11` fixes the problem for me.
