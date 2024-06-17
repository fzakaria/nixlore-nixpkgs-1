From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: init at 2.2.0
Date: Mon, 17 Jun 2024 07:43:56 +0000
Message-ID: <314550.c2172533434@nixpkgs.nixlore.dev>
In-Reply-To: <314550@nixpkgs.nixlore.dev>
References: <314550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314550#issuecomment-2172533434
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @lheckemann did you maybe have luck with `--default-routes`? 👀 

It looks like `--add-routes` works correctly on my machine, but `--default-routes true` creates a non-working tunnel (nothing passes through it) and I'm wondering whether maybe that's some NixOS's firewall thingie.
