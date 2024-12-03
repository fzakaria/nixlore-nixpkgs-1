From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Tue, 03 Dec 2024 08:14:17 +0000
Message-ID: <361174.c2513824653@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#issuecomment-2513824653
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed the `config-dir` tho for `vm.args`. I was having runaway memory issues without it being set.
