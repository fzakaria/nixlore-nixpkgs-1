From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Thu, 30 May 2024 12:42:17 +0000
Message-ID: <313374.c2139472563@nixpkgs.nixlore.dev>
In-Reply-To: <313374@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#issuecomment-2139472563
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Andy3153 sorry it may seem annoying at first, but nixpkgs is trying to maintain atomic commits, this is very useful for automatic git bisects.

because of this first commit violates CI meta check https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes . meta.maintainers must be set

so i would ask you to squash 1st and 3rd commits, then adding yourself to maintainers list needs to happen first. as for lib removal than can be separate commit or it can be squashed with init commit

appreciate your cooperation
