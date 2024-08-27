From: "mrjones2014" <mrjones2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Tue, 27 Aug 2024 23:05:24 +0000
Message-ID: <326675.c2313723183@nixpkgs.nixlore.dev>
In-Reply-To: <326675@nixpkgs.nixlore.dev>
References: <326675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326675#issuecomment-2313723183
X-GitHub-Login: mrjones2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks macos style window buttons. This does nothing:

```nix
pkgs.tokyonight-gtk-theme.override { tweakVariants = [ "macos" ]; };
```

Am I doing something wrong or is this broken?
