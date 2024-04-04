From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add xor
Date: Thu, 04 Apr 2024 19:38:44 +0000
Message-ID: <301556.c2038068202@nixpkgs.nixlore.dev>
In-Reply-To: <301556@nixpkgs.nixlore.dev>
References: <301556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301556#issuecomment-2038068202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, makes sense! Let's have a code comment explaining the `!` though, because that's not obvious. Also I'd appreciate a test or two, see https://github.com/NixOS/nixpkgs/blob/053ab7f57cb02e4e1945618f1e6dba148a5419a5/lib/tests/misc.nix#L205-L215.
