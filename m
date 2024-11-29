From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Fri, 29 Nov 2024 11:08:28 +0000
Message-ID: <359602.r2469671091@nixpkgs.nixlore.dev>
In-Reply-To: <359602@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#pullrequestreview-2469671091
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A bunch of missing runtime deps that need to be added to PATH. 

Would be great if we could add a sanity check to `passthru.tests` that tries to run each of these programs. Do you think that's feasible? I know there are a lot and not all of them are easy to test.
