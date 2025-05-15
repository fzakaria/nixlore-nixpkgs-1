From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mk-python-derivation: fix config.doCheckByDefault being ignored
Date: Thu, 15 May 2025 14:57:46 +0000
Message-ID: <300338.c2884144422@nixpkgs.nixlore.dev>
In-Reply-To: <300338@nixpkgs.nixlore.dev>
References: <300338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300338#issuecomment-2884144422
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the intention is indeed to enable check by default unless disabled, in that case the default argument `config.doCheckByDefault` in the parameter list is confusing and should be removed.

Oh yep, it looks like that was addressed in https://github.com/NixOS/nixpkgs/pull/308377.
