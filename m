From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nototools: move to top-level
Date: Sat, 24 May 2025 11:24:02 +0000
Message-ID: <410417.c2906781280@nixpkgs.nixlore.dev>
In-Reply-To: <410417@nixpkgs.nixlore.dev>
References: <410417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410417#issuecomment-2906781280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might as well drop typed-ast for good.

But nototools does in fact depend on it.

EDIT: Never mind, seems like it's listed in requirements.txt for no reason.
