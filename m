From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syspower: init at 0-unstable-2024-12-12
Date: Mon, 09 Dec 2024 23:34:07 +0000
Message-ID: <363716.rc1876910241@nixpkgs.nixlore.dev>
In-Reply-To: <363716.patch.0afc9367873d@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev> <363716.patch.0afc9367873d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716#discussion_r1876910241
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Sorta a nitpick, but it'd be better for this commit to go *before* the syspower to help with any bisecting :)
