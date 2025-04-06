From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Sun, 06 Apr 2025 01:12:34 +0000
Message-ID: <391100.c2781161261@nixpkgs.nixlore.dev>
In-Reply-To: <391100@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#issuecomment-2781161261
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can probably skip the changelog entry for something that has been `knownVulnerabilities` for many years. The `throw` seems like enough to me.

That's fair. I asked for it in this case specifically because it has some out-of-tree usages according to a GitHub search, and was also included in stable NixOS releases for almost a decade.

Ultimately it's up to the PR author if they want to add the entry (the changelog entry is a **non-blocking nitpick**).
