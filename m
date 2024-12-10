From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsh-you-should-use: adopt, modernize, hardcode tput dependency
Date: Tue, 10 Dec 2024 09:20:45 +0000
Message-ID: <363849.r2491589474@nixpkgs.nixlore.dev>
In-Reply-To: <363849@nixpkgs.nixlore.dev>
References: <363849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363849#pullrequestreview-2491589474
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I think hardcoding `tput` is okay in this context since the plugin is not buil, therefore cache misses aren't too much of a hassle.

Reviewed-by: NotAShelf <NotAShelf@users.noreply.github.com>
