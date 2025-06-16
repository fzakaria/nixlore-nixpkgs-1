From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Mon, 16 Jun 2025 21:17:17 +0000
Message-ID: <414495.c2978177733@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2978177733
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping and the summary @ElvishJerricco !
I'm not used to Elm but from what I can see the last release of Elm was 6 years ago and parts of the ecosystem seem to be behind in terms of maintenance.

Downgrading the TLS library does not seem like an appropriate solution (there are pretty good reasons why TLS 1.0 and 1.1 and some setups are disabled).

That does not seem like a nixpkgs specific issue. Given it seems there is little chance for short term progress upstream, is there any reason left for us at nixpkgs to tag the whole thing with `knownVulnerabilities` due to lack of upstream maintenance?
