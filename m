From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 19:54:50 +0000
Message-ID: <411160.r2882365434@nixpkgs.nixlore.dev>
In-Reply-To: <411160@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#pullrequestreview-2882365434
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to test my own understanding: if you trigger an `eval` run on a draft PR and then later undraft it, that'll be one `eval` run and two `reviews` runs - even if the "first" run hadn't finished when undrafting?

Concept looks good to me, and I don't see any issues in the diff.
