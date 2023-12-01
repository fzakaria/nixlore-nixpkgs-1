From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vprof: init at 0.38
Date: Fri, 01 Dec 2023 14:44:01 +0000
Message-ID: <271419.c1836232742@nixpkgs.nixlore.dev>
In-Reply-To: <271419@nixpkgs.nixlore.dev>
References: <271419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271419#issuecomment-1836232742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but for now it might be better to get the source from PyPI.

Indeed, it works fine with the Pypi sources: no need to bother with the `buildNpmPackage` stuff.
The only downsides is that the tests are not shipped there, so we cannot really run them. Does that matter ?
