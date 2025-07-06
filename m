From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 13:09:18 +0000
Message-ID: <422897.c3041470076@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3041470076
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is like, a good widespread practice

Not really, it's only security through obscurity and easy to figure out with a port scanner.

Like I said what you really want to change is the port of the nginx virtual host: https://search.nixos.org/options?channel=25.05&show=services.nginx.virtualHosts.%3Cname%3E.listen.*.port
