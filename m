From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_yojson_conv: 0.15.1 -> 0.17.0
Date: Tue, 13 May 2025 21:25:34 +0000
Message-ID: <348404.r2838167853@nixpkgs.nixlore.dev>
In-Reply-To: <348404@nixpkgs.nixlore.dev>
References: <348404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348404#pullrequestreview-2838167853
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `x86_64-linux`; all good. Any chance to see this merged?

I will also add that `ppx_yojson_conv` and `ppx_yojson_conv_lib` should probably be kept in version lock sync, and therefore handled in the same subdirectory of nixpkgs, but that might be for another PR.

Reviewed-by: Niols <Niols@users.noreply.github.com>
