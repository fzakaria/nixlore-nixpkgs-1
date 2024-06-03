From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: wrapQtApp hook broke libexec/plasma-sourceenv.sh
Date: Mon, 03 Jun 2024 15:30:46 +0000
Message-ID: <316784.c2145518388@nixpkgs.nixlore.dev>
In-Reply-To: <316784@nixpkgs.nixlore.dev>
References: <316784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316784#issuecomment-2145518388
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's definitely easier, I'm just not entirely sure how correctly it'll work with weird shells... Though I guess /bin/sh is already assumed POSIX.
