From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86BoxManagerX: init at 1.7.6.0-e
Date: Tue, 26 Aug 2025 18:35:31 +0000
Message-ID: <307611.c3225287849@nixpkgs.nixlore.dev>
In-Reply-To: <307611@nixpkgs.nixlore.dev>
References: <307611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307611#issuecomment-3225287849
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, I should not have neglected this PR so much. Sorry.

86Box 5.0 comes with a builtin VM manager, and while I'm not sure that makes 86BoxManagerX fully obsolete by any means, it does somewhat obviate the need for this, and therefore I would prefer to not add the maintenance burden of adding another external manager to Nixpkgs. If anyone still wants to pick this up, please feel free to take over where I left off.
