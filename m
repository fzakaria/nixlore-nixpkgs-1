From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.lze: init at 1.8.4
Date: Mon, 26 Aug 2024 07:51:01 +0000
Message-ID: <336067.c2309571874@nixpkgs.nixlore.dev>
In-Reply-To: <336067@nixpkgs.nixlore.dev>
References: <336067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336067#issuecomment-2309571874
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found a bug in a new handler, fixed the bug in the new handler. otherwise unchanged. You couldnt exactly get an error from the bug because it prevented itself from ever triggering said bugged code, but it was still a bug.
