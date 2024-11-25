From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzip: 1.11.1 -> 1.11.2
Date: Mon, 25 Nov 2024 23:07:50 +0000
Message-ID: <352797.c2499216536@nixpkgs.nixlore.dev>
In-Reply-To: <352797@nixpkgs.nixlore.dev>
References: <352797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352797#issuecomment-2499216536
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lafrenierejm looks like even `libzip` failed to build for you. Do you have a build log that has a hint what was failing? Chances are your system got overloaded (reviewing packages against `staging` is fragile, i'm not sure `nixpkgs-review` can handle it as is).

Yeah, looks like there were local disk space issues. I had kicked off the review and then walked away. I'll try a more selective rebuild and see how those go. Apologies for the noise!
