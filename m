From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron_32: init at 32.1.1, bitwarden-desktop: 2024.8.2 -> 2024.9.0
Date: Fri, 20 Sep 2024 15:45:13 +0000
Message-ID: <343097.r2318656343@nixpkgs.nixlore.dev>
In-Reply-To: <343097@nixpkgs.nixlore.dev>
References: <343097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343097#pullrequestreview-2318656343
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested bitwarden-desktop (after rebasing this onto latest nixos-unstable branch). This included building electron_32 from source successfully on x86_64-linux.

While the other changes look good, my approval should probably not be seen as “enough” for them.

Note also that electron-chromedriver update got merged in https://github.com/NixOS/nixpkgs/pull/341973.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
