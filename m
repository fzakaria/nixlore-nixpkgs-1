From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: creates separate vendor directory per hostPlatform
Date: Thu, 17 Apr 2025 20:05:00 +0000
Message-ID: <399518.c2813904444@nixpkgs.nixlore.dev>
In-Reply-To: <399518@nixpkgs.nixlore.dev>
References: <399518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399518#issuecomment-2813904444
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps, but still: I don't know if we're supposed to use `pkgsBuildBuild.cargo`.

It might work but it would still just be a band-aid fix.

The best thing would be if we asked the actual rust maintainers.
