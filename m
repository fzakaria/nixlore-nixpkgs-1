From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Tue, 24 Sep 2024 16:41:04 +0000
Message-ID: <308097.r2325830178@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#pullrequestreview-2325830178
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commit should have the form of `alvr: 20.6.1 -> 20.11.0; build from source`, based on what I see from other commits.
I have made one comment about vendoring the lock file as well.
If you have the energy after this HUGE PR and interaction, it would be nice to update it to `20.11.1`, if not, then it's fine, it can be a separate PR.

But otherwise, this works _really_ well. I tested it yesterday without any issues. I really appreciate you undertaking this huge challenge :)
