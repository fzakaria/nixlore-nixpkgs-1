From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Birdtray hard codes a default path
Date: Tue, 27 Feb 2024 06:54:56 +0000
Message-ID: <291745.c1965898506@nixpkgs.nixlore.dev>
In-Reply-To: <291745@nixpkgs.nixlore.dev>
References: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745#issuecomment-1965898506
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you've added thunderbird to `environment.systemPackages`, then something like `/run/current-system/sw/bin/thunderbird` should work in the settings.
