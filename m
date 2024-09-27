From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscaled: after NetworkManager-wait-online
Date: Fri, 27 Sep 2024 03:56:22 +0000
Message-ID: <344678.c2378352245@nixpkgs.nixlore.dev>
In-Reply-To: <344678@nixpkgs.nixlore.dev>
References: <344678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344678#issuecomment-2378352245
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's specifically to do with NetworkManager. It should still happen before the network-online.target.
