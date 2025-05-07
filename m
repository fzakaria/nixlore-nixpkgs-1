From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: passthru common src attributes
Date: Wed, 07 May 2025 21:39:40 +0000
Message-ID: <404702.c2860456259@nixpkgs.nixlore.dev>
In-Reply-To: <404702@nixpkgs.nixlore.dev>
References: <404702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404702#issuecomment-2860456259
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real non-ugly fix would involve my favorite function [`lib.extendMkDerivation`](https://noogle.dev/f/lib/extendMkDerivation) which allows for this sort of extension much more naturally. But I'm not holding this PR up for that.
