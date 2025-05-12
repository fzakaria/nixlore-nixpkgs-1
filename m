From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sta: unbreak on darwin
Date: Mon, 12 May 2025 01:04:46 +0000
Message-ID: <406304.c2870440710@nixpkgs.nixlore.dev>
In-Reply-To: <406304@nixpkgs.nixlore.dev>
References: <406304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406304#issuecomment-2870440710
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW

```
$ nix build --print-build-logs --no-link --refresh github:NixOS/nixpkgs/pull/406304/head#sta.tests.sanity-check
$ echo $?
0
```
