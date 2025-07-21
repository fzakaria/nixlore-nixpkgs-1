From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Mon, 21 Jul 2025 12:02:56 +0000
Message-ID: <425551.c3096457106@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3096457106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `-p <list of packages> -I nixpkgs=.`
>
> My testing shows that `lix` does not support this style at all. `nix-shell` just exits with code 1 without any message.

To clarify: This seems to be untrue. Something else went wrong with `lix` and `nix-shell` for me - after a NixOS update + reboot this seems to work, too.
