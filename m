From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests/fscrypt: f2fs auxiliary mount test
Date: Thu, 05 Jun 2025 00:33:46 +0000
Message-ID: <414045.rc2127730745@nixpkgs.nixlore.dev>
In-Reply-To: <414045.patch.6574644b613d@nixpkgs.nixlore.dev>
References: <414045@nixpkgs.nixlore.dev> <414045.patch.6574644b613d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414045#discussion_r2127730745
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fscrypt.nix b/nixos/tests/fscrypt.nix
> @@ -6,47 +6,81 @@
> [...]
> -  testScript = ''
> -    def login_as_alice():
> -        machine.wait_until_tty_matches("1", "login: ")
> -        machine.send_chars("alice\n")
> -        machine.wait_until_tty_matches("1", "Password: ")
> -        machine.send_chars("foobar\n")
> -        machine.wait_until_tty_matches("1", "alice\@machine")
> +  testScript = # python

This line of comment should be removed.
