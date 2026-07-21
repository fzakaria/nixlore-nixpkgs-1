From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Tue, 21 Jul 2026 13:02:50 +0000
Message-ID: <316496.c5034376985@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#issuecomment-5034376985
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is a new version of driver. But I don't have enough time to change package nor testing it.
> Also I should resolve conflict in maintainer-list.nix file and force-push, am I right?

Yes, if there's still a merge conflict you should fix it preferably when you get time to update the package, and test it, since it will likely happen again if the file is changed in the meantime.
