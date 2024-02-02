From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb: Cleanups and fix cross compilation.
Date: Fri, 02 Feb 2024 13:13:36 +0000
Message-ID: <285792.c1923776854@nixpkgs.nixlore.dev>
In-Reply-To: <285792@nixpkgs.nixlore.dev>
References: <285792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285792#issuecomment-1923776854
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for mongo 4.4 and 5.0, but not 6.0. It seems that the 6.0 error is on master though, so not related to this change. EDIT: Hm, actually 5.0 builds normally but fails to cross compile. 4.4 cross compiles fine though.
