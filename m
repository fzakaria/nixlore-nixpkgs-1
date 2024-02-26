From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Mon, 26 Feb 2024 16:38:29 +0000
Message-ID: <282377.c1964598560@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1964598560
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my [sound.nix](https://github.com/philiptaron/nix-config/blob/lex/sound.nix#L60-L62) configuration.

```
ln: failed to create symbolic link '/nix/store/518frv5hpih882nkqq3ap4hk369bxmry-etc/etc/pipewire/pipewire.conf.d/99-input-denoising.conf': Permission denied
```

The fix was to switch to the declarative syntax, which was worth the breakage. See the referenced commit.
