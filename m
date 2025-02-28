From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-bin: don't wrap inside libexec
Date: Fri, 28 Feb 2025 17:17:12 +0000
Message-ID: <384865.c2691167164@nixpkgs.nixlore.dev>
In-Reply-To: <384865@nixpkgs.nixlore.dev>
References: <384865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384865#issuecomment-2691167164
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When packaging an electron based app on linux, we immediately remove the electron that's copied into the package and re-wrap the app using the ${electron}/bin/electron binary.

So, no, currently it won't do anything to impact users.
