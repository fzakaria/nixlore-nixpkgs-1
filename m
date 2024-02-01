From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Thu, 01 Feb 2024 10:29:14 +0000
Message-ID: <285393.c1920999130@nixpkgs.nixlore.dev>
In-Reply-To: <285393@nixpkgs.nixlore.dev>
References: <285393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285393#issuecomment-1920999130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce this on nixos-unstable with python310Packages.debugpy, python311Packages.debugpy is cached and python312Packages.debugpy is marked broken because pbr isn't compatible with 3.12.

> Is there a workaround to always pick the python package with the version currently supported by nixpkgs?

Yes, you can use python3Packages.
