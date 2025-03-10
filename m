From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: unify free-standing bash indent with Nix-embedded bash indent
Date: Mon, 10 Mar 2025 15:13:14 +0000
Message-ID: <388089.r2671343935@nixpkgs.nixlore.dev>
In-Reply-To: <388089@nixpkgs.nixlore.dev>
References: <388089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388089#pullrequestreview-2671343935
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approve of the principle. Having to reformat shell when moving it in and out of a file has annoyed me in the past. Since mixing indentation size in a filter is weird, two spaces is the clear choice.

Note that the above gets strange if you apply it to Python in NixOS tests, though...

I'll give this some time for other approvals or objections to come in.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
