From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.h5py: use environment to spare mpi4py setup.py substitutions
Date: Thu, 17 Apr 2025 05:32:58 +0000
Message-ID: <383649.c2811789456@nixpkgs.nixlore.dev>
In-Reply-To: <383649@nixpkgs.nixlore.dev>
References: <383649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383649#issuecomment-2811789456
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: H5PY_SETUP_REQUIRES will be deprecated someday.

I think what they meant in that comment is that *Python's packaging support for setup_requires will be deprecated someday. That will happen in the far future so I anticipate, so I wouldn't worry in the meantime.

Thanks for the review!
