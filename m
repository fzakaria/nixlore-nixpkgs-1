From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (part 2)
Date: Tue, 14 Jan 2025 18:14:50 +0000
Message-ID: <373658.r2550678249@nixpkgs.nixlore.dev>
In-Reply-To: <373658@nixpkgs.nixlore.dev>
References: <373658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373658#pullrequestreview-2550678249
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All changes look good and very straightforward. Due to `replaceVars` checks, I know that if there are missing replacements or failed replacements, building the package would expose them. That's great.

I also love that this is a net negative LOC change.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
