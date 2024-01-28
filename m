From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't add paths to XDG_DATA_DIRS before /run/current-system/sw/share
Date: Sun, 28 Jan 2024 10:07:43 +0000
Message-ID: <282076.c1913541838@nixpkgs.nixlore.dev>
In-Reply-To: <282076@nixpkgs.nixlore.dev>
References: <282076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282076#issuecomment-1913541838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [`platformdirs` API](https://pypi.org/project/platformdirs/), you can pass `multipath=True` kwarg.
