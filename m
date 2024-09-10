From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchYarnDeps: fix by deduplicating requests
Date: Tue, 10 Sep 2024 18:17:43 +0000
Message-ID: <336784.c2341698571@nixpkgs.nixlore.dev>
In-Reply-To: <336784@nixpkgs.nixlore.dev>
References: <336784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336784#issuecomment-2341698571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good. Took a random package to test that nothing is horribly broken due to this:

```
nix build -Lf. vim-language-server.offlineCache --rebuild
```

And it passed. Thanks.
