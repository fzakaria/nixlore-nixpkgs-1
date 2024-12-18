From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bookstack: fix unintended escaping of nginx locations
Date: Wed, 18 Dec 2024 08:00:59 +0000
Message-ID: <363581.c2550610656@nixpkgs.nixlore.dev>
In-Reply-To: <363581@nixpkgs.nixlore.dev>
References: <363581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363581#issuecomment-2550610656
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nixos/stable/#sec-replace-modules
Then instead of importing it from unstable, download the module files to a local dir that you import.
