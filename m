From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: add `environmentFile` option
Date: Thu, 03 Jul 2025 08:47:12 +0000
Message-ID: <415394.c3031421645@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394#issuecomment-3031421645
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many `LoadCredential` examples in nixpkgs (and some might be more relevant -- e.g. load secret into env var -- but I don't know which):

```
$ git grep LoadCredential | wc -l
129
```
