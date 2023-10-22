From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 12:08:26 +0000
Message-ID: <262686.c1774076726@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774076726
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your configuration seems to be depending on "$HOME" environment being set and needs to be fixed because this is impure. This is one of the things that #258571 changes and it is expected (so no bug here).

That $HOME related warning/error is from fish. It just complains my $HOME(/var/empty) is not writable. It will not exit with error.
