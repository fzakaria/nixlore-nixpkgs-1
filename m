From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix tailscaled-autoconnect blocking indefinitely when connection is unsuccessful
Date: Sun, 29 Jun 2025 08:54:26 +0000
Message-ID: <418285.c3016432213@nixpkgs.nixlore.dev>
In-Reply-To: <418285@nixpkgs.nixlore.dev>
References: <418285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418285#issuecomment-3016432213
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/396399

Here I have switched to serviceType notify, so systemd will kill it after 90s.

What happens for you if it doesnt come up?
