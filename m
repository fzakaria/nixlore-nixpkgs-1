From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Mon, 07 Jul 2025 06:16:17 +0000
Message-ID: <422897.c3043603715@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3043603715
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason why the snap has a "port" option is that it comes as a full package including and apache webserver. As far as I saw the "port" option changes the ports where the apache server is listening.

The nixos equivalent would be to run netxcloud + nginx and configure the nginx virtual host for nextcloud to listen on a different port.
