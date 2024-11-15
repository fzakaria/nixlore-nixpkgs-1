From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: substitute absolute path in arc_summary to modinfo
Date: Fri, 15 Nov 2024 14:45:59 +0000
Message-ID: <356006.r2438806649@nixpkgs.nixlore.dev>
In-Reply-To: <356006@nixpkgs.nixlore.dev>
References: <356006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356006#pullrequestreview-2438806649
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good. Built 2.1, 2.2, unstable. Tested running `arc_summary -d` on 2.2 (as that matches my kmod).

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
