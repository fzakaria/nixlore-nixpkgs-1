From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.shellcheck: refactor, update docs, and simplify tests
Date: Sat, 08 Mar 2025 00:17:50 +0000
Message-ID: <385940.rc1985868978@nixpkgs.nixlore.dev>
In-Reply-To: <385940.rc1982720726@nixpkgs.nixlore.dev>
References: <385940@nixpkgs.nixlore.dev> <385940.rc1982720726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385940#discussion_r1985868978
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -1533,9 +1533,6 @@
>    "tester-shellcheck-inputs": [
>      "index.html#tester-shellcheck-inputs"
>    ],
> -  "tester-shellcheck-param-src": [
> -    "index.html#tester-shellcheck-param-src"
> -  ],

We (@philiptaron and I) were unable to get this to work -- adding it as a key caused the nix manual to fail to build, so we settled on just breaking the link, because this particular instance was irregular and arguably shouldn't have been added in the first place.
