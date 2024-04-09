From: "gfsd3v" <gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Tue, 09 Apr 2024 08:46:16 +0000
Message-ID: <261103.c2044469114@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-2044469114
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ProminentRetail the next release of LunarVim is taking a while, I was thinking about overriding to use `master` instead of `1.3.0`, I've noticed [here](https://github.com/NixOS/nixpkgs/pull/261103/files#diff-fd3ada280cbac7160977230e88b80395876af9993f673f64dc3ba14e2ad0d1beR34) that u are using `tags` and  `fetchFromGitHub` to "get `LunarVim`", I'm not too versed on `Nix`, `LunarVim` doesn't have a `master` tag (obviously), any suggestion on how to go about overriding this to fetch from master?
