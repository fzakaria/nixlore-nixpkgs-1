From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Tue, 13 Feb 2024 02:52:18 +0000
Message-ID: <286503.c1940338983@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-1940338983
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taken me a while to get to this but its become obvious that if this is something people care to change that it should be more easily accessible. my approach was to override the jellyfin packages `jellyfin-web` to change that file before its copied to `$out` in the install phase.. that just *feels* stupid.
