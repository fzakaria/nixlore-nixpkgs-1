From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: init at 1.3.0
Date: Sat, 10 Feb 2024 12:48:52 +0000
Message-ID: <272264.c1936999611@nixpkgs.nixlore.dev>
In-Reply-To: <272264@nixpkgs.nixlore.dev>
References: <272264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272264#issuecomment-1936999611
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may also have to mark `meta.broken = stdenv.isDarwin;` or set `meta.platforms = lib.platforms.linux;`
