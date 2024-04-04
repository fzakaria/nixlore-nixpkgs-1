From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: tbb: 2021.8.0 -> 2021.11.0
Date: Thu, 04 Apr 2024 15:20:54 +0000
Message-ID: <301549.c2037502719@nixpkgs.nixlore.dev>
In-Reply-To: <301549@nixpkgs.nixlore.dev>
References: <301549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301549#issuecomment-2037502719
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like this PR already contains the commit from #301391. I would suggest removing that commit from this PR (since it doubles the effort for reviewers) and marking this PR as a draft.

I included that commit since it's needed for this PR to build. I did take your suggestion and change the PR to a draft. Once #30191 is resolved I will rebase and remove the `tbb` update commit.

> That said, I tested the change, and it's all right.

Thanks for testing.
