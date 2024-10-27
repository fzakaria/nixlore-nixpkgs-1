From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:21:38 +0000
Message-ID: <347194.rc1818154985@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818067768@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818067768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818154985
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/compat-helpers.sh b/pkgs/development/interpreters/python/compat-helpers.sh

> If we want to eventually move off of the `*Array` variants and reduce complexity now, we could also keep `*Array` as is for now and add variants without the Array-suffix but with "proper" support from the start.
> 
> Then we can start the migration from Array to non-Array - and at the same time deal with the proper handling for spaces, bash evaluation etc.
> 
> WDYT?

Sounds great!
