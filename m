From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Tue, 20 May 2025 13:21:23 +0000
Message-ID: <384404.c2894392907@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2894392907
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, integrating a private key is a no-go. Sorry, I didn't notice that beforehand 😔

This is covered here https://github.com/NHAS/reverse_ssh/issues/107

Unless there is a change https://github.com/NHAS/reverse_ssh/issues/200 I do not think it should be included as package.
Or at least I don't see a way of doing it securely with nix.
