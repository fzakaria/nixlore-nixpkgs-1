From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfdt: Rename the package to pylibfdt
Date: Mon, 07 Jul 2025 18:29:02 +0000
Message-ID: <420985.c3046154812@nixpkgs.nixlore.dev>
In-Reply-To: <420985@nixpkgs.nixlore.dev>
References: <420985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420985#issuecomment-3046154812
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is that Meson is making the `setup.py` output the compiled Python module into the `build/build` directory, but the upstream test is looking for it in the source directory.
