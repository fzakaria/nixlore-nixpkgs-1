From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiken: init at 1.0.29-alpha
Date: Sun, 28 Jul 2024 21:27:39 +0000
Message-ID: <297914.c2254654651@nixpkgs.nixlore.dev>
In-Reply-To: <297914@nixpkgs.nixlore.dev>
References: <297914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297914#issuecomment-2254654651
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please either set `meta.platforms = lib.platforms.linux;` or `meta.broken = stdenv.isDarwin;`
