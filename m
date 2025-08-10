From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Sun, 10 Aug 2025 13:12:02 +0000
Message-ID: <410912.c3172622475@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-3172622475
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay on getting back to you, had some busy weekends with not much time & motivation to work on this. I think I've implemented most of the review comments - note that I've also included my pigeonhole patch to fix the sieve permission error in nixpkgs as upstream hasn't been that responsive so far. See #388463, I'll be cherrypicking these commits (minus the RFC42 one) to that PR in a bit
