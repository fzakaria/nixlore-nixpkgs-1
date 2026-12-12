From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Sat, 12 Dec 2026 03:23:34 +0000
Message-ID: <487343.c7643338365@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#issuecomment-7643338365
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212032334.HbxYWvtBNuYTAK1U4O5ANUfCFWjh1Xz-Zlh7NZFmfic@z>

I think this broke macOS:

```
error: builder for '/nix/store/gccifrcvhqa0w95h9q5crszrxa025n1k-gnuplot-6.0.6.drv' failed to produce output path for output 'info' at "/nix/store/r8zkbw3yrr6zgvwvjg10yh00i3fi0yqh-gnuplot-6.0.6-info"
```

Removing `info` from outputs makes it succeed.
