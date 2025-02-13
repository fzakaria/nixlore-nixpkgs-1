From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiodbc
Date: Thu, 13 Feb 2025 12:05:29 +0000
Message-ID: <381423.c2656396766@nixpkgs.nixlore.dev>
In-Reply-To: <381423@nixpkgs.nixlore.dev>
References: <381423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381423#issuecomment-2656396766
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the symlink is created [here](https://github.com/openlink/iODBC/blob/996a08110431410c6543b37e7917d0af788dedf9/iodbc/install_libodbc.sh#L139) .
