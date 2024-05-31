From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules: improve cross-compilation support
Date: Fri, 31 May 2024 14:49:34 +0000
Message-ID: <270242.c2142433150@nixpkgs.nixlore.dev>
In-Reply-To: <270242@nixpkgs.nixlore.dev>
References: <270242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270242#issuecomment-2142433150
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not really sure if `puppet-bolt` is a good test case without #316023.

Edit: yes, it doesn’t build without this PR, but does with 9b73495f9465 cherry-picked (pkgsCross.gnu64 from aarch64-linux).
