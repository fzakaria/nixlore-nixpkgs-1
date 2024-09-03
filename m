From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan: enable building statically
Date: Tue, 03 Sep 2024 14:28:20 +0000
Message-ID: <339226.r2277624260@nixpkgs.nixlore.dev>
In-Reply-To: <339226@nixpkgs.nixlore.dev>
References: <339226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339226#pullrequestreview-2277624260
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice! :+1:

I think that there is still some room for future refactoring, for example `extraConfigureFlags`, `extraPatches`, `postPatch` seems superfluous with `overrideAttrs`; but given the obvious benefit I don't consider that a blocker.

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
