From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 10:33:36 +0000
Message-ID: <374977.c2604336095@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#issuecomment-2604336095
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@autra I'm not sure what you said for numpy. propagatedBuildInputs and dependencies are the same according to https://github.com/NixOS/nixpkgs/blob/d9e47de23efc3fbc57c79a5cfa4726fb4ca6424d/pkgs/development/interpreters/python/mk-python-derivation.nix#L365-L370
