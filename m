From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-launcher: init at 7.8.0
Date: Wed, 19 Jun 2024 22:31:19 +0000
Message-ID: <321115.c2179529778@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115#issuecomment-2179529778
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further examination, the PKGBUILD specifies that it's only supposed to build for x86_64. Going to restrict it to x86_64-linux, x86_64-darwin and x86_64-windows for now
