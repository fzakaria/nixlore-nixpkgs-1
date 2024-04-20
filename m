From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Package.pyowm: add missing dependency setuptools
Date: Sat, 20 Apr 2024 09:13:26 +0000
Message-ID: <305275.c2067613251@nixpkgs.nixlore.dev>
In-Reply-To: <305275@nixpkgs.nixlore.dev>
References: <305275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305275#issuecomment-2067613251
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pyowm requires pkg_resources which is provided by setuptools

Indeed, https://github.com/csparpa/pyowm/blob/master/pyowm/commons/cityidregistry.py#L7
