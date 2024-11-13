From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: deprecate 'format = "other/pyproject"'
Date: Wed, 13 Nov 2024 12:58:04 +0000
Message-ID: <355654.c2473549348@nixpkgs.nixlore.dev>
In-Reply-To: <355654@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654#issuecomment-2473549348
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess when converting `format = "pyproject";` to `pyproject = true`, you often need to add `setuptools` to `build-system` no ?
