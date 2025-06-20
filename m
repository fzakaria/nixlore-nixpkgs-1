From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock-powerbar-module: Fix systemctl command paths
Date: Fri, 20 Jun 2025 16:20:20 +0000
Message-ID: <418468.r2946734615@nixpkgs.nixlore.dev>
In-Reply-To: <418468@nixpkgs.nixlore.dev>
References: <418468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418468#pullrequestreview-2946734615
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As systemctl version is expected to keep in sync with systemd version, I'm not very in favor of this change. But these simple commands should work fine.
