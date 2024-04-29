From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 15.0.0 -> 16.0.0
Date: Mon, 29 Apr 2024 14:19:12 +0000
Message-ID: <307306.c2082881132@nixpkgs.nixlore.dev>
In-Reply-To: <307306@nixpkgs.nixlore.dev>
References: <307306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307306#issuecomment-2082881132
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gdal` failure is surprising, at least it builds successfully from 1f385c1e6b22f5e0143cce1c6490d131b80f52dd. I also tried a few more, like `python311Packages.fiona`, `pdal`, `t-rex`, and `sumo`. All of them successful.

I just removed the `postPatch` from `pyarrow`, that should fix the Python 3.12 errors.
