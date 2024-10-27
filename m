From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:27:10 +0000
Message-ID: <347194.c2440127650@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2440127650
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There used to be a lot of `*Phase+=" somePhase"` before #339117. #339117 also targets `*Phases+=(somePhase)`, but some were not caught up as they are more challenging to discover using regular expression search.

I wasn't aware of that PR. I see that doing the same for the last remaining `*Phases` here makes sense. But in that case, this should be a commit doing all of the remaining ones together? (`grep -r 'Phases+=' pkgs` still shows me ~8 more on your branch)
