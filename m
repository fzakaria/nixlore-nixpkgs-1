From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Wed, 18 Sep 2024 22:35:07 +0000
Message-ID: <330595.c2359564825@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2359564825
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By splitting up the generated code into smaller chunks we can avoid that.

Good thought! Though I do believe that `git repack` already does some sort of content-defined chunking, diff storing, or other deduplication. Might be worth verifying before diving into this head first.
