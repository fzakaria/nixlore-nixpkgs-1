From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Emacs updates and QOL cleanups
Date: Sun, 21 Sep 2025 03:56:05 +0000
Message-ID: <331060.c3315479628@nixpkgs.nixlore.dev>
In-Reply-To: <331060@nixpkgs.nixlore.dev>
References: <331060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331060#issuecomment-3315479628
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologise for poor English, I am talking specifically about emacsPackages, this is what checked by repology. For example emacsPackages.afterglow has unstable version, while repology expects stable https://repology.org/project/emacs%3Aafterglow/versions.

I am wondering should we expose afterglow and other packages through emacsPackages with unstable version by default if package already have stable version in melpa stable? Repology expects stable if exists, otherwise unstable, but repology is not perfect and may not suite our needs
