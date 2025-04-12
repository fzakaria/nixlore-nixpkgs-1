From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Sat, 12 Apr 2025 12:14:29 +0000
Message-ID: <360897.c2798808786@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-2798808786
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/indigo-dc/oidc-agent/blob/4fb35a62b81abe9f542a7d6dd86fb022ab5c1073/Makefile#L192C11-L192C22
oidc-agent seems to have logic for `webkitgtk_4_1` but wiring that up to nix likely takes some work
