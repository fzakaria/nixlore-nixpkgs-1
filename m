From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: unbreak
Date: Thu, 01 May 2025 13:53:23 +0000
Message-ID: <401897.c2844887424@nixpkgs.nixlore.dev>
In-Reply-To: <401897@nixpkgs.nixlore.dev>
References: <401897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401897#issuecomment-2844887424
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not quite sure that make sense to apply a commit from the repo as a patch, why not just bump the git commit hash ?

This package has releases, it's not on latest branch. We could use latest commit and mark it as unstable but I don't think that it's a good reason to do that given that the software is maintained upstream.
