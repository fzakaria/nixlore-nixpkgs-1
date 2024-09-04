From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix eval related to `with lib;` removal
Date: Wed, 04 Sep 2024 16:09:05 +0000
Message-ID: <339356.r2280647673@nixpkgs.nixlore.dev>
In-Reply-To: <339356@nixpkgs.nixlore.dev>
References: <339356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339356#pullrequestreview-2280647673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There are four real issues here, three that affect eval/functionality and one that affects diagnostics. The rest of the files can be reverted or committed, it doesn't really matter. 

I _prefer_ to revert, since `map` is shorter than `lib.map`, but I'll leave that up to you, @eclairevoyant.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
