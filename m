From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: 0.13.0 -> 0.14.0
Date: Sun, 09 Mar 2025 09:29:32 +0000
Message-ID: <387924.c2708756982@nixpkgs.nixlore.dev>
In-Reply-To: <387924@nixpkgs.nixlore.dev>
References: <387924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387924#issuecomment-2708756982
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I have seen in other places in `nixpkgs`, but the overrides for this would look odd. Imagine `(zls.override { zig_0_14 = zig_0_13; })`.
