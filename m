From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytensor: 2.18.6 -> 2.20.0
Date: Sat, 09 Mar 2024 23:10:25 +0000
Message-ID: <294574.c1987005490@nixpkgs.nixlore.dev>
In-Reply-To: <294574@nixpkgs.nixlore.dev>
References: <294574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294574#issuecomment-1987005490
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's wait for `pymc` to work with this new version of `pytensor`:
```
Checking runtime dependencies for pymc-5.10.4-py3-none-any.whl
  - pytensor<2.19,>=2.18.1 not satisfied by version 2.19.0
```
