From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 17:14:26 +0000
Message-ID: <416719.c2972883787@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972883787
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly wondered what would happen when a file has been deleted in the meantime. So an old PR touches file A, but file A has been removed on master. The map doesn't contain it.

But that wouldn't be a problem - because that would mean the PR would be merge conflicted anyway. Such PRs need manual action anyway and in the meantime the labels don't need to be "correct". (I'm also not even sure how such a PR would be labeled with the eval-based labeling...)
