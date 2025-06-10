From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rp2040js: init at 1.1.1
Date: Tue, 10 Jun 2025 18:02:08 +0000
Message-ID: <413734.c2960173493@nixpkgs.nixlore.dev>
In-Reply-To: <413734@nixpkgs.nixlore.dev>
References: <413734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413734#issuecomment-2960173493
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just hoping to get a proper `--version` flag merged upstream

IMO, the version flag and corresponding check are not strictly necessary for derivations. Of course it makes automatic updates easier, but in the meantime also manual testing updates can be done.
