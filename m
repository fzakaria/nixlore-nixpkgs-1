From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_14.pkgs.timescaledb_toolkit
Date: Wed, 29 Nov 2023 11:03:39 +0000
Message-ID: <269710.c1831679027@nixpkgs.nixlore.dev>
In-Reply-To: <269710@nixpkgs.nixlore.dev>
References: <269710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269710#issuecomment-1831679027
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding the culprit @yrd I tried to somehow pin the llvmPackages version in the build of the package but couldn't figure out how. Eventually I tried upgrading the package to the latest version and got that working, so hopefully that can get merged and this can be solved :)
