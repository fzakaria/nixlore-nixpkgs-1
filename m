From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: 3.2.3 -> 3.3.0
Date: Thu, 18 Apr 2024 08:17:34 +0000
Message-ID: <304074.c2063297532@nixpkgs.nixlore.dev>
In-Reply-To: <304074@nixpkgs.nixlore.dev>
References: <304074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304074#issuecomment-2063297532
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently upstream broke float parsing: https://github.com/kislyuk/yq/issues/187

This made it to my system and broke my config lol.
