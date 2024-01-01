From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Mon, 01 Jan 2024 23:32:02 +0000
Message-ID: <278130.c1873524310@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1873524310
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the extractor is able to extract .tar.xz archives.

Indeed I see other packages (e.g. `gcc`) that don't complain about their `.tar.xz` source from `fetchurl`. I've yet to see whether I see any difference that could explain the erroneous result.
