From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Thu, 31 Oct 2024 00:21:20 +0000
Message-ID: <351868.c2448725176@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2448725176
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a backwards‐incompatible change, right? We’re past the feature freeze.

Depends on how strict we are with backwards-incompatible. Some deprecated function overloads have been removed. `ceph` was affected by that and we had to cherry-pick a fix from upstream to work around that. There are also some python packages with overly strict version bounds against `pyarrow`.

But sure, waiting for the unfreeze is the less risky option.
