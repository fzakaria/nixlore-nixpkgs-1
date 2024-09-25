From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.11.6 -> 2.12.1
Date: Wed, 25 Sep 2024 09:07:38 +0000
Message-ID: <343643.c2373503365@nixpkgs.nixlore.dev>
In-Reply-To: <343643@nixpkgs.nixlore.dev>
References: <343643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343643#issuecomment-2373503365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be that ofborg runs them with more cores than upstream in github actions hence the raciness. Maybe we could reduce maxprocesses to 4 or so but that makes the failures just less likely I imagine.

@ofborg build paperless-ngx
