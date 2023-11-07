From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `lib.fileset.optional :: Bool -> FileSet -> FileSet`
Date: Tue, 07 Nov 2023 17:33:30 +0000
Message-ID: <266106.c1799301553@nixpkgs.nixlore.dev>
In-Reply-To: <266106@nixpkgs.nixlore.dev>
References: <266106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266106#issuecomment-1799301553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais A wrapping `lib.unions` is needed to convert the list returned by `lib.optional[s]` to a file set. Though I have also played around with the thought of implicitly coercing lists of filesets to their union, which would remove the need for that.
