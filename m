From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "CODEOWNERS: Watch the maintainers lists"
Date: Fri, 09 Feb 2024 07:37:09 +0000
Message-ID: <282684.c1935459721@nixpkgs.nixlore.dev>
In-Reply-To: <282684@nixpkgs.nixlore.dev>
References: <282684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282684#issuecomment-1935459721
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We chatted in matrix beforehand and I agreed that it's too much. One of the problems is that people think you are responsible for reviewing their pr and not just the maintainers part and then they get upset if you don't find time to do so.

I wrote some python code to figure out who's maintainer entries were added/dropped/modified in the pr.
I just need to finish writing the ci stuff that posts a comment and updates it on push events to the pr.

But I got sick in between and then had a bunch of other stuff come up and organized google summer of code for the nixos foundation so.. I'll get to it once I have more energy again.
