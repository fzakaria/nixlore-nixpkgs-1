From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy derivations produce broken python installation for x86_64-linux
Date: Mon, 15 Jan 2024 03:21:38 +0000
Message-ID: <280855.c1891242807@nixpkgs.nixlore.dev>
In-Reply-To: <280855@nixpkgs.nixlore.dev>
References: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855#issuecomment-1891242807
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing. Can you share your `nix-shell -p nix-info --run "nix-info -m"` output, and is there any chance you're getting different results due to a difference there?
