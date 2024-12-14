From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: programs.librewolf
Date: Sat, 14 Dec 2024 00:21:29 +0000
Message-ID: <364819.c2542582319@nixpkgs.nixlore.dev>
In-Reply-To: <364819@nixpkgs.nixlore.dev>
References: <364819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364819#issuecomment-2542582319
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you tried using the firefox config and then adding `programs.firefox.package = pkgs.librewolf;`?

That was great advice! It works fine. This way you can install and configure Librewolf system-wide while not being forced to install Firefox, in addition. See [painless-software/nixos-config!6 (GitLab)](https://gitlab.com/painless-software/nixos-config/-/merge_requests/6) for a real-life example.

Note that I'm not experienced with Librewolf as a user, though, so I can't actually tell what works as it usually does and what not. Also, we have a few issues with the current state of the Librewolf package (e.g. #344417). The configuration at least behaves the same way it did with Firefox.

I would like to add this possibility to the [NixOS Wiki](https://nixos.wiki/wiki/Librewolf) as a suggestion. While this is not identical in terms of syntax to the Home Manager suggestion, it is as good as it gets for not having to implement any new feature. I hope that's fine.
