From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 06 May 2025 04:22:04 +0000
Message-ID: <402555.c2853234713@nixpkgs.nixlore.dev>
In-Reply-To: <402555@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#issuecomment-2853234713
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest placing them in `libexec/kraken2` and then linking `kraken2`, `kraken2-build`, `kraken2-inspect`, and possibly `k2` to `bin/`. `k2` also needs `python3` as part of the build inputs.
