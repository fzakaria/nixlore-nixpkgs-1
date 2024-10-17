From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: fix `watchOnly = true;` build
Date: Thu, 17 Oct 2024 09:55:43 +0000
Message-ID: <349244.c2419085355@nixpkgs.nixlore.dev>
In-Reply-To: <349244@nixpkgs.nixlore.dev>
References: <349244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349244#issuecomment-2419085355
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped `"PKG_LDFLAGS="` as it's a remnant of `procps` from  https://github.com/NixOS/nixpkgs/commit/7a59054dce4ab1193b870d3dbe9f3868f1208a71. The variable is not present in `-ng` package.
