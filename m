From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Mon, 05 Feb 2024 22:50:47 +0000
Message-ID: <278130.c1928445425@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1928445425
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, it's weird. And we have no reports of this happening for a different package than libpng, even though `.tar.xz` is very common in nixpkgs.

Actually, while it seems to happen very seldomly, there is at least one issue that looks very similar: https://github.com/NixOS/nixpkgs/issues/20950 (also `tar.xz`).
