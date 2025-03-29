From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.3 -> 8.4
Date: Sat, 29 Mar 2025 16:47:27 +0000
Message-ID: <394112.c2763701701@nixpkgs.nixlore.dev>
In-Reply-To: <394112@nixpkgs.nixlore.dev>
References: <394112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394112#issuecomment-2763701701
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For rutorrent recommended version is 8.1 or 8.2 https://github.com/Novik/ruTorrent/wiki#recommended-requirements

> [rtorrent](http://rakshasa.github.io/rtorrent) 0.9.8, compiled with [xmlrpc-c](http://xmlrpc-c.sourceforge.net/) support. If you don't know where to get it for your system, you are suggested to visit [rtorrent official site](http://rakshasa.github.io/rtorrent).
    Web-server with [PHP 8.1 or 8.2](http://php.net/)
        PHP Extensions: php-mbstring, php-dom, php-libxml (including but not limited to)
    Browser as a local client
        Latest version of Firefox, Google Chrome, Safari, Opera, Microsoft Edge etc.

We should pin it to php 8.2.
