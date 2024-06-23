From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Sun, 23 Jun 2024 17:09:35 +0000
Message-ID: <320122.c2185160853@nixpkgs.nixlore.dev>
In-Reply-To: <320122@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#issuecomment-2185160853
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus @afh @emilazy Thanks for the feedback, I'm going to change the derivation and make it natively compile for `x86_64-darwin`, so it's ready for when `aarch64-darwin` support will be officially released.
