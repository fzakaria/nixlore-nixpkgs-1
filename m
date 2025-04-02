From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix unreproducible builds by compiling .pyc files in the build phase
Date: Wed, 02 Apr 2025 13:43:12 +0000
Message-ID: <395486.r2736330550@nixpkgs.nixlore.dev>
In-Reply-To: <395486@nixpkgs.nixlore.dev>
References: <395486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395486#pullrequestreview-2736330550
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this looks reasonable and seems to work.

I wonder if it wouldn't make more sense to have this in the `postBuild` phase? (but then the `substituteInPlace` would need to move there as well I suppose). Might be worth an experiment but otherwise this is LGTM.

Reviewed-by: raboof <raboof@users.noreply.github.com>
