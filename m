From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Tue, 05 Dec 2023 22:38:47 +0000
Message-ID: <269750.c1841742724@nixpkgs.nixlore.dev>
In-Reply-To: <269750@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#issuecomment-1841742724
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thank you for your advice regarding sharing the `src` and `version`, I've now set things up so that the packages that depend on `snippetexpanderd` now inherit its `src` and `version` as the dependency is already there due to it being required for any of the others to be useful.

I've also retested which packages need `proxyVendor` and found that `snippetexpanderd` doesn't need it, but the other two go packages do.

Prompted by your comment on the weirdness of the project's multiple go.mod files, I've taken another look at it and the next version will be using a single top level go.mod, although for a bunch of reasons I'll be retaining the multiple Makefile setup. Thanks for bringing this weirdness to my attention, much appreciated.

Thanks for your review so far, everything is updated and retested locally by myself, please could you take another look for me?
