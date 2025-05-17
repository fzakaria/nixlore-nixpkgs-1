From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: Automatically label CI changes for backport to 25.05
Date: Sat, 17 May 2025 18:12:14 +0000
Message-ID: <407703.c2888521087@nixpkgs.nixlore.dev>
In-Reply-To: <407703@nixpkgs.nixlore.dev>
References: <407703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407703#issuecomment-2888521087
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record... the chained backports result in a PR title like this for 24.11:

```
[Backport release-24.11] [Backport release-25.05] ci/eval: allow configuration of the system to eval attrpaths on
```

So the backport prefix twice. Not the best either...
