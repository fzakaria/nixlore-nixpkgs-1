From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: don't propagate setuptools
Date: Mon, 08 Apr 2024 08:47:57 +0000
Message-ID: <302154.c2042201090@nixpkgs.nixlore.dev>
In-Reply-To: <302154@nixpkgs.nixlore.dev>
References: <302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302154#issuecomment-2042201090
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I just found that `rio` requires setuptools in [main.py](https://github.com/rasterio/rasterio/blob/842743055124b1b4ef0f43907467a3a95b8fdb82/rasterio/rio/main.py#L35).
