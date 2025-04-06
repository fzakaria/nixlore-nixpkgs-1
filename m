From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: disable `trivialautovarinit` hardening flag
Date: Sun, 06 Apr 2025 12:50:58 +0000
Message-ID: <396533.c2781408335@nixpkgs.nixlore.dev>
In-Reply-To: <396533@nixpkgs.nixlore.dev>
References: <396533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396533#issuecomment-2781408335
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think trying to make this conditional is going to be a world of pain, and arguably if there's an uninitialized variable use somewhere, it's presumably lurking away on gcc too.
