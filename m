From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 16 Feb 2024 12:24:04 +0000
Message-ID: <271493.c1948293403@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#issuecomment-1948293403
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that it's caused by esbuild. Maybe a good enough solution is per-platform hashes, like this: https://github.com/NixOS/nixpkgs/blob/8ecf09944fe1cf1ce5b08d34dbcd134e5764f0f1/pkgs/by-name/ki/kiwitalk/package.nix#L67-L73
