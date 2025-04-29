From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Tue, 29 Apr 2025 17:43:59 +0000
Message-ID: <401250.c2839711699@nixpkgs.nixlore.dev>
In-Reply-To: <401250@nixpkgs.nixlore.dev>
References: <401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250#issuecomment-2839711699
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh combination of this and #402739 breaks eval, because two `patches` lists. We're fixing.
