From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: Improve performance
Date: Mon, 11 Dec 2023 09:53:12 +0000
Message-ID: <267309.c1849702009@nixpkgs.nixlore.dev>
In-Reply-To: <267309@nixpkgs.nixlore.dev>
References: <267309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267309#issuecomment-1849702009
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear how easily and broadly such a transformation can be applied. We don't want to accidentally make currently light weight closures heavier in places where we humans would not apply the rule. Here's an issue for it:
- https://github.com/NixOS/nix/issues/9592
