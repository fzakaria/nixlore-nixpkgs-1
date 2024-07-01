From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: do not override fixupPhase
Date: Mon, 01 Jul 2024 06:18:41 +0000
Message-ID: <323587.c2199327553@nixpkgs.nixlore.dev>
In-Reply-To: <323587@nixpkgs.nixlore.dev>
References: <323587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323587#issuecomment-2199327553
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't know if using preFixup or calling the hooks would be more correct here.

Or perhaps refactoring stdenv phases to avoid such footguns 😅
