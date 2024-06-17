From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Mon, 17 Jun 2024 20:45:21 +0000
Message-ID: <294314.c2174391677@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#issuecomment-2174391677
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to run these tests locally BTW:

```
nix build -Lf. clevis.passthru.tests
```
