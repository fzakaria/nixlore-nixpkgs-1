From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart.nix: evaluation error when seed=null
Date: Mon, 23 Jun 2025 18:19:49 +0000
Message-ID: <419331.c2997464144@nixpkgs.nixlore.dev>
In-Reply-To: <419331@nixpkgs.nixlore.dev>
References: <419331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419331#issuecomment-2997464144
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, seems like our documentation is also ~incorrect~ (edit: inaccurate) here, stating that null generates a randomized seed, rather than recommending the use of `"random"`: https://www.freedesktop.org/software/systemd/man/latest/systemd-repart.html#--seed=
