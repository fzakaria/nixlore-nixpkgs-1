From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] traefik: 3.0.4 -> 3.1.2, fix CVE-2024-45410
Date: Sat, 28 Sep 2024 11:09:17 +0000
Message-ID: <344222.c2380604862@nixpkgs.nixlore.dev>
In-Reply-To: <344222@nixpkgs.nixlore.dev>
References: <344222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344222#issuecomment-2380604862
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone unsure about the patch, here is the diff between upstream and scrumplex's fix https://0x0.st/XgPE.txt

here are the raw links to the patches 
- upstream: https://github.com/traefik/traefik/commit/584144100524277829f26219baaab29a53b8134f.patch 
- scrumplex (this pr): https://github.com/NixOS/nixpkgs/blob/3002cd2380d272a295efa174b3148cb5b7d632e2/pkgs/servers/traefik/fix-CVE-2024-45410.patch
