From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATES: remove the package request template
Date: Fri, 21 Mar 2025 19:23:54 +0000
Message-ID: <391926.r2707047241@nixpkgs.nixlore.dev>
In-Reply-To: <391926@nixpkgs.nixlore.dev>
References: <391926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391926#pullrequestreview-2707047241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, I think the incentives are bad here: it encourages people to add packages they don’t necessarily care about or don’t have the necessary domain knowledge to ensure are working over time. The result will often be broken packages or ones that get abandoned. As there is always going to be more and more software that Nixpkgs hasn’t packaged and achieving consensus that a piece of software is not worth packaging is hard, the number of these issues will basically inevitably grow forever.

I don’t think there’s *never* an instance where it makes sense to open an issue for software Nixpkgs is missing – e.g. “we don’t package this piece of software that is required for this common piece of hardware to work properly on NixOS” is a reasonable bug report – but we don’t need an entire form template to encourage it, and the Discourse is often going to be a better place for these requests.

I’ll leave time for others to comment, though.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
