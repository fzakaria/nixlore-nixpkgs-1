From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:24:25 +0000
Message-ID: <528046.r6298760989@nixpkgs.nixlore.dev>
In-Reply-To: <528046@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#pullrequestreview-6298760989
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sadly I didn't think to check for outstanding PRs before I [implemented this in my own config](https://github.com/me-and/nixcfg/tree/980e6dc634f863139bd65f5e0dde21907985ec1b/pkgs/git-surgeon) 😅 

A few quick fixes requested below.

You've also left the automatic update check in place. Often we'll disable those, because they fundamentally don't work with Nix's packaging. This isn't blocking this PR, but you might want to disable them. There's a patch in the directory I've linked to above that'll do it, which you're welcome to copy over here, or you could just use a wrapper that sets `GIT_SURGEON_NO_UPDATE_CHECK`.
