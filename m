From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specialisation: limit the allowed characters in specialisation names
Date: Mon, 12 Aug 2024 11:23:56 +0000
Message-ID: <333952.c2283706704@nixpkgs.nixlore.dev>
In-Reply-To: <333952@nixpkgs.nixlore.dev>
References: <333952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333952#issuecomment-2283706704
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the ACME test:

> Invalid specialisation names: caddy-change-acme-conf, concurrency-limit, httpd-change-acme-conf, httpd-remove-alias, lego-server, nginx-change-acme-conf, nginx-remove-alias, ocsp-stapling, slow-startup
