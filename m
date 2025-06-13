From: "deej-io" <deej-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 13 Jun 2025 12:31:44 +0000
Message-ID: <415886.c2970248234@nixpkgs.nixlore.dev>
In-Reply-To: <415886@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#issuecomment-2970248234
X-GitHub-Login: deej-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs! 🌟
> 
> It is usually preferred to fetch `src` directly from the repo and not from PyPI unless there is a clear reason to do so (see the [Python contributing guidelines](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines)). Fetching from the repo would also allow us to run the test suite of the package in `checkPhase` using [`pytestCheckHook`](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook).

Thank you for point me towards the guidelines. Pushed changes to adhere to them.
