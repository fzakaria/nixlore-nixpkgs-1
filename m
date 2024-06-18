From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 00:58:17 +0000
Message-ID: <299309.c2174707010@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2174707010
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, would it be much trouble, to keep accepting the deprecated `oidcIssuerPrivateKeyFile`, while authelia keeps accepting it (so for the 4.38 release cycle)? That would give nixos authelia users the same upgrade window, that authelia has. (non-blocking)
