From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbor-diag: 0.8.8 -> 0.9.6
Date: Fri, 18 Apr 2025 21:15:12 +0000
Message-ID: <368903.c2816204862@nixpkgs.nixlore.dev>
In-Reply-To: <368903@nixpkgs.nixlore.dev>
References: <368903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368903#issuecomment-2816204862
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out that the `compactor` failure is now actually due to the cbor-diag update :+1:

Pushed a fix and submitted an upstream PR: https://github.com/dns-stats/compactor/pull/91
