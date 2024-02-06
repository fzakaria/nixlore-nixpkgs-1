From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: 1.6.40 -> 1.6.43
Date: Tue, 06 Feb 2024 10:30:53 +0000
Message-ID: <286253.c1929217747@nixpkgs.nixlore.dev>
In-Reply-To: <286253@nixpkgs.nixlore.dev>
References: <286253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286253#issuecomment-1929217747
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also some nits, e.g. switch to .tar.gz in hope of avoiding #278130

It might be possible to stay with `tar.xz` if we can fix the decompression bug globally (attempt here: https://github.com/NixOS/nixpkgs/pull/286721)
