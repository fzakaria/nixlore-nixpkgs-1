From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amberol: 0.10.3 -> 2024.1
Date: Sat, 26 Oct 2024 22:24:48 +0000
Message-ID: <344195.c2439754241@nixpkgs.nixlore.dev>
In-Reply-To: <344195@nixpkgs.nixlore.dev>
References: <344195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344195#issuecomment-2439754241
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it further, Amberol 2024.1 requires GTK 4.16 (https://gitlab.gnome.org/World/amberol/-/commit/efa36d3a6a114e9355f3b7c6e2e41a5e21cebf65). Currently gtk4 on master is 4.14.5.
