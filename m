From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locked Screen with the plasma desktop (Intel/AMD) ISO cant get unlocked
Date: Mon, 10 Jun 2024 12:19:16 +0000
Message-ID: <318782.c2158195035@nixpkgs.nixlore.dev>
In-Reply-To: <318782@nixpkgs.nixlore.dev>
References: <318782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318782#issuecomment-2158195035
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Plasma 6 bug apparently. If you have an empty password it won't let you unlock the screen. The work around is here:

https://old.reddit.com/r/NixOS/comments/1d9fm5k/locked_out_of_nixos_installer/
