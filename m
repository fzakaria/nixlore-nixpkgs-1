From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: init at 2.5.1-unstable-2024-08-18
Date: Sun, 18 Aug 2024 16:21:46 +0000
Message-ID: <335412.c2295316414@nixpkgs.nixlore.dev>
In-Reply-To: <335412@nixpkgs.nixlore.dev>
References: <335412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335412#issuecomment-2295316414
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `pkg-config` is needed due to `tbb` being a bit old. If we use [tbb_2021_11](https://search.nixos.org/packages?channel=24.05&show=tbb_2021_11&from=0&size=50&sort=relevance&type=packages&query=tbb) we can probably skip `pkg-config`.

Thanks, indeed, the newer tbb actually works natively with cmake. Updated PR.
