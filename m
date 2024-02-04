From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripthaus: init at 0.5.1
Date: Sun, 04 Feb 2024 12:01:02 +0000
Message-ID: <286194.c1925723615@nixpkgs.nixlore.dev>
In-Reply-To: <286194@nixpkgs.nixlore.dev>
References: <286194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286194#issuecomment-1925723615
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant i've tried the 'normal' way and got stuck at tests and some compilation errors. Then i messed up the code... Now after re-reading the manual i've set `CGO_ENABLED = 1;` as it shoud be done and (sadly) disabled tests.

Thanks for review and for mentioning `nix-init`, what a great tool i didn't know about!
