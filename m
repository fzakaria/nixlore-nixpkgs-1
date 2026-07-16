From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_202101w: init at 1.0.2
Date: Thu, 16 Jul 2026 09:21:40 +0000
Message-ID: <420219.r4712257492@nixpkgs.nixlore.dev>
In-Reply-To: <420219@nixpkgs.nixlore.dev>
References: <420219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420219#pullrequestreview-4712257492
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may need to add `autoPatchelfHook` to nativeBuildInputs and `(lib.getLib stdenv.cc.cc)` to buildInputs, since ldd `$out/lib/libEpson_202101w.so.1.0.2`lists `libstdc++.so.6 => not found`
