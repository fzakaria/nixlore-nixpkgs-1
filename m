From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 19 Apr 2025 12:51:14 +0000
Message-ID: <380005.c2816695541@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2816695541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To move this PR forward, I'd like to focus on the one thing that should be discussed most:

> This is in contrast to the previous effort to fully support `==` with elaborated platform attrsets: #238331. Also related: #278001.

Previously, the plan has been to get rid of all functions in elaborated platforms to eventually support `==` properly. This PR moves away from this approach.

Are there any objections to this?

If not, I think we should ship the deprecation with 25.05. I would not consider the deprecation itself a breaking change, so I don't think we are bound to the 23rd as a date. Please voice your concerns, if any, until next Friday, the 25th of April.
