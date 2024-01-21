From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sip: fix typo
Date: Sun, 21 Jan 2024 10:06:18 +0000
Message-ID: <282473.c1902577147@nixpkgs.nixlore.dev>
In-Reply-To: <282473@nixpkgs.nixlore.dev>
References: <282473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282473#issuecomment-1902577147
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it to an older `staging` commit since the latest `staging` contains `libplacebo_5` and `vulkan-volk` which do not honour the `pkgs/by-name` policy.
