From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yarn2nix-moretea is GPL-3.0 licensed, should be MIT
Date: Tue, 13 Aug 2024 13:12:33 +0000
Message-ID: <334267.c2286221930@nixpkgs.nixlore.dev>
In-Reply-To: <334267@nixpkgs.nixlore.dev>
References: <334267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334267#issuecomment-2286221930
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, thank you @emilazy for trying to clean up that mess.
I just got the notification from the tracking issue and I feel that a big portion of any blame should go towards my direction because of the introduction in #60429, rather than #108138 
While I (try to) put a lot more thought into licenses today, it didn't cross my mind back then that vendoring with the included license could have such implications.
