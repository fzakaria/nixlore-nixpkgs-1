From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Mon, 27 Nov 2023 15:25:41 +0000
Message-ID: <267548.c1828050446@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1828050446
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to run doom install in a test environment without changing my daily emacs config?

```sh
$ cd $(mktemp -d)
$ export HOME=$PWD
```

Also just fyi, this https://github.com/nix-community/nix-doom-emacs is a project that attempts to solve the doom installation declaratively.
