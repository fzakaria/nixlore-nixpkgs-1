From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sta: unbreak on darwin
Date: Mon, 12 May 2025 00:45:35 +0000
Message-ID: <406304.r2831576755@nixpkgs.nixlore.dev>
In-Reply-To: <406304@nixpkgs.nixlore.dev>
References: <406304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406304#pullrequestreview-2831576755
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run github:NixOS/nixpkgs/pull/406304/head#sta
1
2
3
4
5
6
7
8
9
10
ND      min     max     sum     mean    sd      sderr
10      1       10      55      5.5     2.87228 0.908295
```

Works for me on `aarch64-darwin` 👍

Reviewed-by: Enzime <Enzime@users.noreply.github.com>
