From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladspa-sdk: fix test when /tmp is not writable
Date: Sat, 09 Dec 2023 20:44:10 +0000
Message-ID: <272775.c1848677382@nixpkgs.nixlore.dev>
In-Reply-To: <272775@nixpkgs.nixlore.dev>
References: <272775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272775#issuecomment-1848677382
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat, someone fixed csound-qt.

Result of `nixpkgs-review pr 272775` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- hyper-haskell

  22 packages built:

- csound
- csound-qt
- faust2csound
- flowblade
- hikounomizu
- hydrogen
- kapitonov-plugins-pack
- ladspa-sdk
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- liquidwar
- mlt
- mlt.dev
- python310Packages.mlt
- python310Packages.mlt.dev
- python311Packages.mlt
- python311Packages.mlt.dev
- shotcut
- solfege
- synfigstudio
- tap-plugins

LGTM, thanks!
