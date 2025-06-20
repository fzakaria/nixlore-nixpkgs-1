From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Fri, 20 Jun 2025 22:38:24 +0000
Message-ID: <418219.c2993055815@nixpkgs.nixlore.dev>
In-Reply-To: <418219@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#issuecomment-2993055815
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar enough with resholve. You can try https://github.com/nix-community/patsh instead or use `makeWrapper` to add the required entries to PATH, but don't use `writeShellApplication`.
