From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 29 May 2024 18:17:01 +0000
Message-ID: <311770.r2086101244@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#pullrequestreview-2086101244
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK I think we should do this as is and then do the other as a temp workaround, either as an additional commit in this PR or a separate PR or part of another PR. That will make undoing it once we have a proper fix easier.

Also that patch broke cross compilation for me.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
