From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-vault doesn't function properly without cryfs installed
Date: Sat, 20 Dec 2025 04:38:56 +0000
Message-ID: <273046.c3677372466@nixpkgs.nixlore.dev>
In-Reply-To: <273046@nixpkgs.nixlore.dev>
References: <273046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273046#issuecomment-3677372466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed with this patch https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/plasma/plasma-vault/hardcode-paths.patch
