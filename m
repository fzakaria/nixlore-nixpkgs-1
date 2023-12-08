From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladspa-sdk: fix test when /tmp is not writable
Date: Fri, 08 Dec 2023 10:28:28 +0000
Message-ID: <272775.r1772072363@nixpkgs.nixlore.dev>
In-Reply-To: <272775@nixpkgs.nixlore.dev>
References: <272775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272775#pullrequestreview-1772072363
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

1 package marked as broken and skipped:

- hyper-haskell

  1 package failed to build:

- csound-qt

  21 packages built:

- csound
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

I'm not sure what happened to csound-qt, maybe @hlolli can have a look.

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
