From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 01:04:18 +0000
Message-ID: <261732.r1719109322@nixpkgs.nixlore.dev>
In-Reply-To: <261732@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#pullrequestreview-1719109322
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember to test that directories for which the predicate is `false` are not read. This is part of the (implicit) contract.
Other than that, I think the tests will "write themselves" if that makes sense.
