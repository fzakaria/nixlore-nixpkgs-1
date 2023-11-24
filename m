From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outdated apple SDK `Security` framework
Date: Fri, 24 Nov 2023 14:09:11 +0000
Message-ID: <269646.c1825728469@nixpkgs.nixlore.dev>
In-Reply-To: <269646@nixpkgs.nixlore.dev>
References: <269646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269646#issuecomment-1825728469
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newest available SDK in nixpkgs is 11.1. #229210 will add several of the missing SDKs (newer and older, hopefully). Until that PR is ready and merged, it won’t be possible to build packages that require newer APIs.
