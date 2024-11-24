From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: fix enableTun option
Date: Sun, 24 Nov 2024 14:16:37 +0000
Message-ID: <357276.c2496027200@nixpkgs.nixlore.dev>
In-Reply-To: <357276@nixpkgs.nixlore.dev>
References: <357276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357276#issuecomment-2496027200
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change was also backported to systemd 256.8 that would at least suppress this error:

https://github.com/systemd/systemd/pull/35146
