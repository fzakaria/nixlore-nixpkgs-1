From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscaled: after NetworkManager-wait-online
Date: Fri, 27 Sep 2024 23:43:34 +0000
Message-ID: <344678.c2380289910@nixpkgs.nixlore.dev>
In-Reply-To: <344678@nixpkgs.nixlore.dev>
References: <344678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344678#issuecomment-2380289910
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but think because it wasn't restarting network manager on activation

[This does seem to be the root cause](https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2251302776). I've experienced it personally as well for probably over a year now (so I'm extremely happy to see this 😄)
