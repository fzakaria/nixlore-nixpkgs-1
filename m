From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytermusic: remove Cargo.lock
Date: Wed, 23 Apr 2025 21:39:52 +0000
Message-ID: <401217.c2825559105@nixpkgs.nixlore.dev>
In-Reply-To: <401217@nixpkgs.nixlore.dev>
References: <401217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401217#issuecomment-2825559105
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol the patch cannot be used for a PR targetting `master`, as the Cargo.lock has changed significantly, including a change from `resolver = "3"` to `resolver = "4"`.
