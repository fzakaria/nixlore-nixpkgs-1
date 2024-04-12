From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.signatureSearch: disable package
Date: Fri, 12 Apr 2024 22:45:26 +0000
Message-ID: <302194.c2052649053@nixpkgs.nixlore.dev>
In-Reply-To: <302194@nixpkgs.nixlore.dev>
References: <302194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302194#issuecomment-2052649053
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes it's enough to disable the load test, because the ExperimentHub connection can be made on the first .onLoad() when they start using the package.

I think the problem is when it's not in onLoad or onAttach, but earlier in the install process.
