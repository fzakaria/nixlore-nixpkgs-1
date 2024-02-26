From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 26 Feb 2024 22:49:17 +0000
Message-ID: <287077.r1902185895@nixpkgs.nixlore.dev>
In-Reply-To: <287077@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#pullrequestreview-1902185895
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the hardcoded `stdenv.hostPlatform.isMinGW` predicated should be replaced with either `isCrossBuild` or `lib.meta.availableOn stdenv.hostPlatform <package>`. Otherwise LGTM.
