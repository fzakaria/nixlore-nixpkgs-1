From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Wed, 27 Aug 2025 14:17:37 +0000
Message-ID: <408683.c3228400350@nixpkgs.nixlore.dev>
In-Reply-To: <408683@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#issuecomment-3228400350
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per [our guidelines for package additions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):
> 
> > * Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
> > * Any package depending on a known-vulnerable library should be considered carefully.
> 
> If unpackaged software depends on vulnerable libraries, that should be raised with the upstream of that software for remediation.

I think, I've understand. Anyway, after taking another look at the whole thing, I assume that `gz-sim` is probably also buildable with the existing `libFreeImage` package, which makes the pull request here unnecessary. I thank you for your efforts in reviewing this and am closing this pull request, as it does not seem to be useful at this time.
