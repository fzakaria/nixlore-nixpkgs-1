From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colord: 1.4.6 -> 1.4.7
Date: Sat, 27 Jan 2024 19:31:08 +0000
Message-ID: <283184.r1847206385@nixpkgs.nixlore.dev>
In-Reply-To: <283184@nixpkgs.nixlore.dev>
References: <283184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283184#pullrequestreview-1847206385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay https://github.com/hughsie/colord/compare/1.4.6...1.4.7
There might be some downfall from systemd service hardening but [upstream YOLO’d it](https://github.com/hughsie/colord/pull/153) so we might as well.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
