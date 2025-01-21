From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.42.3 -> 1.42.4
Date: Tue, 21 Jan 2025 01:13:25 +0000
Message-ID: <367094.c2603436547@nixpkgs.nixlore.dev>
In-Reply-To: <367094@nixpkgs.nixlore.dev>
References: <367094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367094#issuecomment-2603436547
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump broke the mediawiki-init.service for us

```
mediawiki-init-start[2379893]: Deprecated: Use of wfGetDB was deprecated in MediaWiki 1.39. [Called from eval in /nix/store/97ykdwznxv1cflx2gdiiq82dlrg08rbs-mediawiki-full-1.42.4/share/mediawiki/maintenance/eval.php(126) : eval()'d code at line 1] in /nix/store/97ykdwznxv1cflx2gdiiq82dlrg08rbs-mediawiki-full-1.42.4/share/mediawiki/includes/debug/MWDebug.php on line 379
mediawiki-init-start[2379917]: MediaWiki 1.42.4 Updater
mediawiki-init-start[2379917]: wikimedia/parsoid: 0.19.1 installed, 0.19.0 required.
mediawiki-init-start[2379917]: Error: your composer.lock file is not up to date. Run "composer update --no-dev" to install newer dependencies
