From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Sun, 21 Jan 2024 20:42:27 +0000
Message-ID: <264661.c1902758040@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1902758040
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do not forget to page accordingly package maintainers ... `git blame` is there at least

I do not think it is reviewers' duty to ping related (module maintainers, previous PR authors and reviewers) people for **every** PR of a NixOS module.  If you want that for all PRs, the easiest way I can think of is to teach our CI to do that.  If you just want to be notified by PRs you are interested in, you need to find a way to do that on your own.  By the way, if people know existing programs for that, please share it.

That being said, I will ping people related to the module if the PR is not trivial.  If the PR is trivial,  I probably will not do so.  I think adding a `package` option is trivial, accepted (because there are many similar merged PRs and [this][1]) and probably does not break users' systems.

> the package maintainer field is there

I do not consider **package** maintainers related because it is possible that a package maintainer does not use NixOS.

[1]: https://github.com/NixOS/nixpkgs/issues/50476
