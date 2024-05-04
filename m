From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma6: mark dolphin + spectacle as optional packages & reorganize dependencies
Date: Sat, 04 May 2024 22:34:29 +0000
Message-ID: <309127.r2039556688@nixpkgs.nixlore.dev>
In-Reply-To: <309127@nixpkgs.nixlore.dev>
References: <309127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309127#pullrequestreview-2039556688
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick glance at this PR and I notice that the scope of it has been extended and you reorganized a little bit things that shouldn't be part of the single commit in here. At work I usually block this kind of PR.

For the reviewers, wouldn't it be better to just create a single commit containing the changes related to the PR (mark things as optionals) and then only another commit that reformat/reorganize things around?
