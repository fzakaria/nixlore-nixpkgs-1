From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert 376988
Date: Fri, 07 Feb 2025 20:53:49 +0000
Message-ID: <379615.c2644108061@nixpkgs.nixlore.dev>
In-Reply-To: <379615@nixpkgs.nixlore.dev>
References: <379615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379615#issuecomment-2644108061
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther: have a look at [master...yuyuyureka:nixpkgs:nixpkgs-unelaborated-platforms](https://github.com/NixOS/nixpkgs/compare/master...yuyuyureka:nixpkgs:nixpkgs-unelaborated-platforms) for a way to re-use the definitions of the hostPlatform option in a new option exposing the unelaborated platform. Not saying it's perfect, but maybe something to start with :)

Thank you for the suggestion. I think this is another variant of the first thing I tried in eec21001b0f7961cb84fe40512e8238ec3effb87. See also the discussion around https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1943395917 related to it.

Currently we are evaluating a different approach in #380005.
