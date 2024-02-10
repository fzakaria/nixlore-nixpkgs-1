From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 17.2.1 -> 18.0.0
Date: Sat, 10 Feb 2024 01:53:34 +0000
Message-ID: <287492.c1936807106@nixpkgs.nixlore.dev>
In-Reply-To: <287492@nixpkgs.nixlore.dev>
References: <287492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287492#issuecomment-1936807106
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F did  you leave this in draft because of the test skips ?
this update fixes an annoying bug, that can completely lock the shell on high io pressure (so a big nixpkgs-review for example). Getting this merged would be really nice.
