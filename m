From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Mon, 14 Oct 2024 20:21:52 +0000
Message-ID: <346219.c2412152102@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2412152102
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://nixos.wiki/wiki/Caddy#PHP_FastCGI

you will still need `services.phpfpm.pools` (with different user?).
