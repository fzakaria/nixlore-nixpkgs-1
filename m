From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kde-cli-tools: install a symlink to kdesu in bin
Date: Mon, 19 May 2025 12:25:53 +0000
Message-ID: <324779.c2890823914@nixpkgs.nixlore.dev>
In-Reply-To: <324779@nixpkgs.nixlore.dev>
References: <324779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324779#issuecomment-2890823914
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you gonna merge this at one point ?
I think kdesu is now in `${pkgs.kdePackages.kdesu}/include/KF6/kdesu` instead of `${pkgs.kdePackages.kdesu}/libexec/kf6/kdesud`
