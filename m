From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Wed, 27 Aug 2025 14:08:50 +0000
Message-ID: <408683.r3159967020@nixpkgs.nixlore.dev>
In-Reply-To: <408683@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#pullrequestreview-3159967020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per [our guidelines for package additions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):

> * Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
> * Any package depending on a known-vulnerable library should be considered carefully.

If unpackaged software depends on vulnerable libraries, that should be raised with the upstream of that software for remediation.
