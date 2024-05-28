From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Tue, 28 May 2024 17:31:05 +0000
Message-ID: <314058.r2083470180@nixpkgs.nixlore.dev>
In-Reply-To: <314058@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#pullrequestreview-2083470180
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a micro-optimization. I couldn't think of something more significant, except maybe it's worth optimizing the cases where we have no definitions? Only if you're interested in that kind of thing.
