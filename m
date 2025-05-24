From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nelson
Date: Sat, 24 May 2025 15:06:05 +0000
Message-ID: <410436.c2906882192@nixpkgs.nixlore.dev>
In-Reply-To: <410436@nixpkgs.nixlore.dev>
References: <410436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410436#issuecomment-2906882192
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit concerned about the notability of this project. You don't seem to have many contributors, and less than 10 PRs that weren't authored by you. Nixpkgs has a loose policy on the popularity of new packages, as detailed by the following section of the manual:

> How realistic is it that [the package] will be used by other people? It's good that Nixpkgs caters to various niches, but if it's a niche of 5 people, it's probably too small.

If you'd like to see it in Nixpkgs, I'd recommend packaging it yourself once you attain some downstream consumers of your numerical language. For now, I don't think this request should be fulfilled, as computer language processors are complicated systems that take up a lot of maintainer time, and Nixpkgs is perpetually short on maintainers.

I'd also like to remind you that nothing stops you from maintaining a Nix expression on your own repository, or from stepping up to do the work to package and maintain this in Nixpkgs once you reach a greater audience.
