From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: fix warning
Date: Tue, 30 Jul 2024 00:25:52 +0000
Message-ID: <330931.c2257238389@nixpkgs.nixlore.dev>
In-Reply-To: <330931@nixpkgs.nixlore.dev>
References: <330931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330931#issuecomment-2257238389
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the "real fix" is to use `builtins.toFile` instead of pkgs.writeText here :)

(assuming that's possible, but it's worth trying--you should get an error if it doesn't work)
