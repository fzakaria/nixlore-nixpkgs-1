From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpl-typst: init at 0.1.0
Date: Sun, 19 Jan 2025 19:18:17 +0000
Message-ID: <374768.c2600987773@nixpkgs.nixlore.dev>
In-Reply-To: <374768@nixpkgs.nixlore.dev>
References: <374768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374768#issuecomment-2600987773
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay. It seems that there is a missing dependency on `typst` binary. While `mpl-typst` is pure-Python library, it executes `typst` to get shapes, font properties, or produce `*.png`, `*.pdf`, and `*.svg` output during rendering stage.

Not much we can do about that, you could create an issue for it and ping the maintainer of `typst`
