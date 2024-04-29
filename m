From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] btop: 1.2.13 -> 1.3.0
Date: Mon, 29 Apr 2024 20:18:53 +0000
Message-ID: <290123.c2083590038@nixpkgs.nixlore.dev>
In-Reply-To: <290123@nixpkgs.nixlore.dev>
References: <290123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290123#issuecomment-2083590038
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it has always been broken on aarch64-linux on 23.11, I'm inclined to leave it at that because aarch64-linux is a lesser supported platform and btop has added quite a few features since that may be breaking. Stable means stable. I'd rather keep an existing bug than to introduce a new one. 

If you can identify a specific patch that we could include to specifically fix that issue without changing anything else about btop, I'd approve of that.

Otherwise I won't be the one to merge this. I won't block the merge of this either though if someone else thinks this fits the criteria of a backport or is uncritical enough to not break the rest of stable.
