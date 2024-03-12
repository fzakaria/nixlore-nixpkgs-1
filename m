From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: use explicit attrsets instead of an implicitly recursive attrset
Date: Tue, 12 Mar 2024 21:17:42 +0000
Message-ID: <295383.r1932650422@nixpkgs.nixlore.dev>
In-Reply-To: <295383@nixpkgs.nixlore.dev>
References: <295383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295383#pullrequestreview-1932650422
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wouldn't recommend to indirectly promote direct use of `builtins`, as explained in the comment.
