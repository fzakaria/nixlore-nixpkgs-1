From: "AmazinAxel" <AmazinAxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Sun, 23 Feb 2025 04:17:12 +0000
Message-ID: <381980.c2676559615@nixpkgs.nixlore.dev>
In-Reply-To: <381980@nixpkgs.nixlore.dev>
References: <381980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381980#issuecomment-2676559615
X-GitHub-Login: AmazinAxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devurandom the errors in the log you provided was caused by [this change](https://github.com/NixOS/nixpkgs/pull/370750) as can be seen from the missing symlinks 
Setting `dontCheckForBrokenSymlinks` to true inside the wrangler expression will fix the build error - but this should only be considered a temporary solution
