From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 17:29:07 +0000
Message-ID: <288072.r1952930118@nixpkgs.nixlore.dev>
In-Reply-To: <288072@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#pullrequestreview-1952930118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Changes look better, but I'd split the changes to 2 different commits:

```
_86box: use preFixup and `makeWrapperArgs` instead of `postFixup`
_86box: support unfree roms
```

If you'd use the `stdenv.mkDerivation(finalAttrs: {})` style, that should go to a separate commit as well.
