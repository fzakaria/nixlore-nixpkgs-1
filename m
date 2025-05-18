From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trgui-ng: init at 1.4.0-unstable-2025-05-18
Date: Sun, 18 May 2025 03:41:33 +0000
Message-ID: <408232.c2888745390@nixpkgs.nixlore.dev>
In-Reply-To: <408232@nixpkgs.nixlore.dev>
References: <408232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408232#issuecomment-2888745390
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I wanted to build a `-web` variant for use with `TRANSMISSION_WEB_HOME`, but I'll leave that work to somebody else.~~

EDIT: done in the second commit, as `trgui-ng.passthru.frontend`. Not sure whether to expose e.g: `trgui-ng-web` as a top-level attribute for easier discovery.

EDIT2: I've done just that in the third commit.
