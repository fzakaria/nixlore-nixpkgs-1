From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: refactor to reduce downstream closure size
Date: Wed, 03 Jan 2024 08:54:54 +0000
Message-ID: <277224.c1875028201@nixpkgs.nixlore.dev>
In-Reply-To: <277224@nixpkgs.nixlore.dev>
References: <277224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277224#issuecomment-1875028201
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can check out a PR locally and run nixpkgs-review rev HEAD (for single-commit PRs) and it will build changed derivations vs master rather than whatever branch it's targeting (i.e. staging).

Thank you for suggestion. I tried similar approach. I ran nixpkgs-review against `nixos-unstable` branch

```
nixpkgs-review rev --branch nixos-unstable HEAD
```

in hope to reduce number of required builds, but it was still trying to build few thousands of packages.
