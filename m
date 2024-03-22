From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.1.0 -> 1.1.2
Date: Fri, 22 Mar 2024 14:17:04 +0000
Message-ID: <297649.c2015204295@nixpkgs.nixlore.dev>
In-Reply-To: <297649@nixpkgs.nixlore.dev>
References: <297649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297649#issuecomment-2015204295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/rjj0l8ngklgvnvz7isnrrmwq56bd23r3-frankenphp-1.1.1-go-modules.drv':
         specified: sha256-pYjn3JwnzJBS2zCxKFux1zYOQoiZePKvie859awQeUk=
            got:    sha256-gxBD2KPkWtAM0MsaQ9Ed4QDjJCg1uJQpXvnCOnAsZTw=
```
