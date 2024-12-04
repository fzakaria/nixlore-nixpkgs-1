From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "workflows/eval: Add the eval summary as a comment"
Date: Wed, 04 Dec 2024 16:27:07 +0000
Message-ID: <361388.c2517951223@nixpkgs.nixlore.dev>
In-Reply-To: <361388@nixpkgs.nixlore.dev>
References: <361388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361388#issuecomment-2517951223
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis I'm not a huge fan, because at least in a lot of my PRs I completely remove the checkmarks and rewrite appropriate ones myself, and I don't really want CI to mess with that, especially when rebuild count is irrelevant anyways. Also it just seems conceptually wrong, the comment is user-written and not meant for CI output. I'm also concerned on what happens when a user updates the description around the same time as CI, that seems reconcilable, but that shouldn't even be a concern imo.

> The data is already available in the summary page for the eval jobs, so arguably a commit status... would not be any more visible than that?

It takes two button presses to get to the summary page (the first one gets you to the [details page](https://github.com/NixOS/nixpkgs/actions/runs/12163712558/job/33924020051?pr=361802), and then finding where the summary is is not obvious), while with a commit status it would be a single click that can lead to any page. And people are already used to that from ofborg.
