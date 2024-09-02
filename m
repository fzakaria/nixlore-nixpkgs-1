From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.16-unstable-2024-08-18
Date: Mon, 02 Sep 2024 19:53:12 +0000
Message-ID: <336255.c2325249908@nixpkgs.nixlore.dev>
In-Reply-To: <336255@nixpkgs.nixlore.dev>
References: <336255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336255#issuecomment-2325249908
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found the issue, I need to use `glew` instead of glew-egl. See [here](https://github.com/NixOS/nixpkgs/blob/8dd85c637c66ed74bb631486015b19914752c69b/pkgs/top-level/aliases.nix#L530).
