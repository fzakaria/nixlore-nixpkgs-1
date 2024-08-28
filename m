From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagic "label" option doesn't produce text
Date: Wed, 28 Aug 2024 12:25:09 +0000
Message-ID: <337834.c2315182427@nixpkgs.nixlore.dev>
In-Reply-To: <337834@nixpkgs.nixlore.dev>
References: <337834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337834#issuecomment-2315182427
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, as I can't reproduce on my NixOS 24.05 machine. You definetely should get at least an error message.

What is your NixOS `fonts.*` configuration?

Running your command in a Nix sandbox fails btw, probably due to a missing `/etc/fonts`. Not sure wether that behaviour is acceptable or not, but it seems to be different from your problem.

```
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
magick: unable to read font `' @ error/annotate.c/RenderFreetype/1654.
```
