From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cup
Date: Tue, 27 May 2025 05:54:52 +0000
Message-ID: <410427.c2911196585@nixpkgs.nixlore.dev>
In-Reply-To: <410427@nixpkgs.nixlore.dev>
References: <410427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410427#issuecomment-2911196585
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@kuflierl](https://github.com/kuflierl) It's really cool that you've taken on this as a challenge. Are there configuration variables to set the path to the configuration or where does it expect them?

As far as I can see the binary only accepts config from ENV variables and from a config file if specified with `-c`.
See https://cup.sergi0g.dev/docs/configuration.

For it to integrate into nixos, it might make sense to write a module for it. However I currently don't really have the time to do something like that.

On a different note, here is everything I still want to fix before upstream:
- [x] correct build input types for the static site generator
- [x] make cross-compile possible
- [x] test on aarch64
- [ ] determine usability on macos/Darwin
- [x] add update script parameters
- [x] add a build parameter to only build the CLI
