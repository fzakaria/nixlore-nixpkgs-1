From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Thu, 28 Mar 2024 18:13:02 +0000
Message-ID: <297654.c2025827992@nixpkgs.nixlore.dev>
In-Reply-To: <297654@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#issuecomment-2025827992
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started reviewing in docs team meeting today.

This is a rabbit hole, because there is overlapping [documentation on updating FOD hashes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#sources) that ended up in contributor documentation, where it arguably shouldn't be. There are also repetitions of the same mantra in [various other places](https://github.com/search?q=fakeHash+repo%3Anixos%2Fnixpkgs+path%3A*.md&type=Code&ref=advsearch&l=&l=). Ideally we'd merge all of that in the manual's fetcher section, and link to it from everywhere else.

I'll push a few commits to improve the wording on the new stuff, but recommend splitting out the reference documentation in a different PR to get some of that work merged already.
