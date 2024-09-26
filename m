From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscaled: after NetworkManager-wait-online
Date: Thu, 26 Sep 2024 20:31:13 +0000
Message-ID: <344678.c2377879739@nixpkgs.nixlore.dev>
In-Reply-To: <344678@nixpkgs.nixlore.dev>
References: <344678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344678#issuecomment-2377879739
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stuff I didn't think about: is NetworkManager-wait-online.service on every nixos installation, and what would happen if it wasn't the case?

Or just use `network-online.target`
