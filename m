From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Document handleTest deprecation
Date: Fri, 21 Feb 2025 10:06:29 +0000
Message-ID: <383870.c2674119452@nixpkgs.nixlore.dev>
In-Reply-To: <383870@nixpkgs.nixlore.dev>
References: <383870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383870#issuecomment-2674119452
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other aspect is that with `runTest` evaluation is considerably more efficient by default. I forgot the exact details, but I think that with `handleTest` nixpkgs gets re-evaluated several times, whereas with `runTest` the same evaluation gets re-used.

In the past I moved several big nixos tests over to `runTest` just to speed up evaluation on my local machine while working on stuff.
