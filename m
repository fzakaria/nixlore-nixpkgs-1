From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.shellcheck: refactor, update docs, and simplify tests
Date: Thu, 06 Mar 2025 05:37:11 +0000
Message-ID: <385940.rc1982720726@nixpkgs.nixlore.dev>
In-Reply-To: <385940.patch.3de1aeac1f3b@nixpkgs.nixlore.dev>
References: <385940@nixpkgs.nixlore.dev> <385940.patch.3de1aeac1f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385940#discussion_r1982720726
X-GitHub-Login: GetPsyched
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

Unsure why the id was removed, but if we're going ahead with that, it would be good to point the now removed id to its parent so that the links to this id don't break

```suggestion
  "tester-shellcheck-param-src": [
    "index.html#tester-shellcheck-inputs"
    "index.html#tester-shellcheck-param-src"
  ],
```
