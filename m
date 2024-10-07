From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.furl: disable failing test for all python version
Date: Mon, 07 Oct 2024 13:11:10 +0000
Message-ID: <346401.c2396892089@nixpkgs.nixlore.dev>
In-Reply-To: <346401@nixpkgs.nixlore.dev>
References: <346401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346401#issuecomment-2396892089
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is failing with

```
        12444|     openimajgrabber = callPackage ../applications/blockchains/sparrow/openimajgrabber.nix {};
        12445|     openjdk = jdk22.override { enableJavaFX = true; };
             |               ^
        12446|   };
```

I'm not sure how it relates with this PR.
