From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gettext (mingwW64)
Date: Tue, 15 Apr 2025 16:43:52 +0000
Message-ID: <398669.c2806819331@nixpkgs.nixlore.dev>
In-Reply-To: <398669@nixpkgs.nixlore.dev>
References: <398669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398669#issuecomment-2806819331
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a issue with the bundled gettext-tools/gnulib-lib/localtime.c, and has been resolved by 0.24.
