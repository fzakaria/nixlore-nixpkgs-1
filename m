From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Wed, 28 May 2025 16:03:31 +0000
Message-ID: <411547.r2875647114@nixpkgs.nixlore.dev>
In-Reply-To: <411547@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#pullrequestreview-2875647114
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm amenable to this PR and the introduction of `lib.strings.replaceString`. What do others think, especially @roberth  and the long-time shepherds of `lib`?

I'm also interested in whether there are commonly used strings for substitution such that could get tree-wide performance wins if they were made common.
