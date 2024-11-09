From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roboto-flex: init at 3.200
Date: Sat, 09 Nov 2024 23:48:22 +0000
Message-ID: <353851.c2466513362@nixpkgs.nixlore.dev>
In-Reply-To: <353851@nixpkgs.nixlore.dev>
References: <353851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353851#issuecomment-2466513362
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another package depends on roboto. You need to adjust all dependent packages' inputs for the new game.

It has nothing to do with `rec`.

Your rebase looks fine to me.
