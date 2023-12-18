From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: init at 0.7.0
Date: Mon, 18 Dec 2023 17:43:16 +0000
Message-ID: <275057.c1861165894@nixpkgs.nixlore.dev>
In-Reply-To: <275057@nixpkgs.nixlore.dev>
References: <275057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275057#issuecomment-1861165894
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean a simple version test? In case you think of something more complex, can you point me to an example?

Something like `nixos/tests/matrix/synapse.nix`, but with MAS instead of builtin authentication.
