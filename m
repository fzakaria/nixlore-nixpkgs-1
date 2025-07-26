From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Sat, 26 Jul 2025 11:19:48 +0000
Message-ID: <397611.c3121638535@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#issuecomment-3121638535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every released version of Yosys since Yosys ~0.52~ 0.54 is unsuitable for building Amaranth code due to [this bug](https://github.com/YosysHQ/yosys/pull/5182). All Amaranth packages will be broken as a result of merging this PR.
> 
> The versions of Yosys that are able to correctly translate Amaranth code are 0.53 or current HEAD.

Thank you for this information. So we have three choices regarding `yosys`:
1. Wait for the next stable release, which should work (as the current `HEAD` is working)
2. Revert to 0.53.0
3. Bump to `0.54.0-unstable-2025-07-XX`

Do you have an opinion on those options?
