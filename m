From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm: add top-level attribute
Date: Thu, 25 Apr 2024 19:26:29 +0000
Message-ID: <306796.c2078025647@nixpkgs.nixlore.dev>
In-Reply-To: <306796@nixpkgs.nixlore.dev>
References: <306796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306796#issuecomment-2078025647
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is broken because of:

```
       error: attribute 'npm' missing

       at /ofborg/checkout/3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/by-name/au/authentik/package.nix:69:46:

           68|       -c ./scripts/api-ts-config.yaml \
           69|         --additional-properties=npmVersion=${nodejs.pkgs.npm.version} \
             |                                              ^
           70|         --git-repo-id authentik --git-user-id goauthentik
       Did you mean one of np, nrm or pnpm?
```

How would you advise to fix this?
