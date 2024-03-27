From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Wed, 27 Mar 2024 00:05:34 +0000
Message-ID: <299294.c2021680952@nixpkgs.nixlore.dev>
In-Reply-To: <299294@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#issuecomment-2021680952
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i thought that new packages all go under `by-name`

I think it'd be better to keep `itsycal` in `pkgs/os-specific/darwin/` and wait until #293498 merges, then migrate over to `by-name` with `darwin.installBinaryPackage`.

If the consensus here is to init `itsycal` in `by-name` or something else, we should follow that.
