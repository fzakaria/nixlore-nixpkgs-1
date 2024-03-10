From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 15:34:25 +0000
Message-ID: <292993.c1987270736@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1987270736
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm... would you mind trying out if adding [2da789a](https://github.com/NixOS/nixpkgs/commit/2da789a409c67c99c7e7b27730256d42f10a5601) to `.git-blame-ignore-revs` helps to retain a bit of the history of the previous file?
> > No idea if that works out, but maybe worth a try?
> 
> I think that's a great idea, not sure whether to wait to do this in a second PR (maybe in the follow up cleanup PR), once this is merged, to avoid having to change the commit hash.

To make this work, we will have to split the commit into two commits - otherwise git won't detect the rename in the first place. I just did that in the last push and will add the actual commit to the git-blame-ignore-revs file in the next PR. My test branch was here: https://github.com/wolfgangwalther/nixpkgs/blame/postgresql-refactor-gitblame-ignore/pkgs/servers/sql/postgresql/ext/default.nix - the blame works correctly there.
