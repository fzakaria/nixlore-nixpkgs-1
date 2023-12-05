From: "kingarrrt" <kingarrrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim: only wrap rc if not empty
Date: Tue, 05 Dec 2023 00:00:20 +0000
Message-ID: <271907.c1839768517@nixpkgs.nixlore.dev>
In-Reply-To: <271907@nixpkgs.nixlore.dev>
References: <271907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271907#issuecomment-1839768517
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I'd appreciate a CC on the PR.

Looking deeper I now see that this change is in the wrong place anyway. I believe it would be helpful if, following the principle of least surprise, wrapRc defaults to false so that ~/.config/init.vim "just works".
