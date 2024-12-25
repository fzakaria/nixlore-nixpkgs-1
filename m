From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Wed, 25 Dec 2024 20:28:36 +0000
Message-ID: <368177.c2561993915@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2561993915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR only migrates `drv.meta.changelog` to use `src.tag`, which is lazily evaluated and thus not a problem for most override cases. If src is overridden to use a `rev` then the url would be incorrect anyway
