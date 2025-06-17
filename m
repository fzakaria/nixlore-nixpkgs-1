From: "supermario" <supermario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 00:13:11 +0000
Message-ID: <414495.c2978528349@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2978528349
X-GitHub-Login: supermario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are Elm users (myself included) who would like to be able to continue using Elm via nixpkgs. I've also tagged Elm's author on Slack to make him aware. 

That said – there's definitely something more to this as that original issue referenced is not consistently reproducible (we run [Lamdera](lamdera.com), a full-stack Elm PaaS with thousands of Elm apps that continues to install packages from packages.elm-lang.org just fine) so I'm skeptical the current assessment of the failure mode has the full picture.

We're actively looking into this.
