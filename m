From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiodbc
Date: Thu, 13 Feb 2025 12:45:38 +0000
Message-ID: <381423.c2656494001@nixpkgs.nixlore.dev>
In-Reply-To: <381423@nixpkgs.nixlore.dev>
References: <381423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381423#issuecomment-2656494001
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can either patch [the install script](https://github.com/openlink/iODBC/blob/996a08110431410c6543b37e7917d0af788dedf9/iodbc/install_libodbc.sh#L139) to avoid it to create symlink or set `dontCheckForBrokenSymlinks = true;` to disable this check or figure out why is `libiodbc.a` missing.
