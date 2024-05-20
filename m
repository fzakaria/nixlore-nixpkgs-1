From: "admiral0" <admiral0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: 10.9.1 -> 10.9.2
Date: Mon, 20 May 2024 18:10:50 +0000
Message-ID: <313009.c2120953199@nixpkgs.nixlore.dev>
In-Reply-To: <313009@nixpkgs.nixlore.dev>
References: <313009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313009#issuecomment-2120953199
X-GitHub-Login: admiral0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please backport ASAP to 23.11. Due to https://github.com/jellyfin/jellyfin/pull/11671 it causes jellyfin to only bind to localhost in simple setups, which changed the behaviour from 10.8.x in 10.9.0 and 10.9.1. That PR (included in 10.9.2) restores 10.8.x behaviour.
