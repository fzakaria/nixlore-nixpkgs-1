From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Sun, 21 Jul 2024 12:03:38 +0000
Message-ID: <326978.rc1685723030@nixpkgs.nixlore.dev>
In-Reply-To: <326978@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685723030
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpylist2/pylint-fix.patch b/pkgs/development/python-modules/bpylist2/pylint-fix.patch

nixpkgs should not deal with lint issues, those are for upstream to address. If you manage to remove `pytest-lint` from the checkPhase, then please remove this.

But please also consider submitting this upstream :)
