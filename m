From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11 backport] nodejs_22: 22.13.1 -> 22.14.0
Date: Wed, 12 Feb 2025 07:50:49 +0000
Message-ID: <381155.c2652905437@nixpkgs.nixlore.dev>
In-Reply-To: <381155@nixpkgs.nixlore.dev>
References: <381155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381155#issuecomment-2652905437
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter would you have more information on the failure you're seeing? It Works On My Machine™ (and on OfBorg as well):

```console
$ nixpkgs-review pr 381155
…
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/381155

--------- Report for 'aarch64-darwin' ---------
8 packages built:
astro-language-server corepack_22 nodejs-slim_22 nodejs-slim_22.libv8 nodejs_22 nodejs_22.libv8 porn-vault vtsls
```
