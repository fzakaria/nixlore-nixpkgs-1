From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Thu, 18 Jul 2024 19:00:39 +0000
Message-ID: <328205.r2186639824@nixpkgs.nixlore.dev>
In-Reply-To: <328205@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#pullrequestreview-2186639824
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think for such a small package it is fine to not add an extra package. Also I tend to aggree to not use `nginx` or `httpd` (or any other webserver) here. You have the benefit of keeping this module small and not pulling in extra dependencies. 
Also some people use `nginx` other `httpd` others `caddy` etc. This way anyone can use their preferred webserver as a reverse proxy to serve `ifm`
