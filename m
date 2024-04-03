From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Wed, 03 Apr 2024 09:58:05 +0000
Message-ID: <296350.c2034120019@nixpkgs.nixlore.dev>
In-Reply-To: <296350@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#issuecomment-2034120019
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/n8wrf84ama5al55dyrivq8lai9znm294-komac-2.1.0-vendor.tar.gz.drv':
         specified: sha256-S9y/SLs763CbLE9OiHYYMOaCrP74HSFiWcaukORLUis=
            got:    sha256-J4QZzbyDr4SDt6LlAy9ZdpqgIufZCZHmOC9eu70wMsM=
```

interestingly. this is recent, since i have ran nixpkgs-review before :shrug:  and didn't get an error
