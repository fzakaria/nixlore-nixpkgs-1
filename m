From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202401: init at 20240116.0
Date: Fri, 26 Jan 2024 13:03:43 +0000
Message-ID: <283956.c1912037754@nixpkgs.nixlore.dev>
In-Reply-To: <283956@nixpkgs.nixlore.dev>
References: <283956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283956#issuecomment-1912037754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume it isn't compatible with the most recent version we already have and we cannot just update that like in the past?

I wanted to do this in two steps:
- Just add the package
- set [`abseil-cpp = abseil-cpp_202401` in `all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/e78f177a8a7a79d6c7e1fcfe509901e87658ec63/pkgs/top-level/all-packages.nix#L20454) (targetting `staging`)
