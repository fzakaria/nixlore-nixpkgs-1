From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mpl-scatter-density: fix build
Date: Sun, 04 May 2025 12:52:06 +0000
Message-ID: <404092.c2849202734@nixpkgs.nixlore.dev>
In-Reply-To: <404092@nixpkgs.nixlore.dev>
References: <404092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404092#issuecomment-2849202734
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to set `writableTmpDirAsHomeHook` in `nativeCheckInputs`:

Thanks for the pointer!

> ```
> mpl_scatter_density/tests/test_scatter_density_artist.py Fatal Python error: Illegal instruction
> ```

This seems to be a known issue with matplotlib: https://github.com/matplotlib/matplotlib/issues/26292.
