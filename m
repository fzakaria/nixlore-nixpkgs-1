From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbping: init at 0.6.1
Date: Thu, 10 Jul 2025 20:02:40 +0000
Message-ID: <369929.c3058866631@nixpkgs.nixlore.dev>
In-Reply-To: <369929@nixpkgs.nixlore.dev>
References: <369929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369929#issuecomment-3058866631
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still got the hash defined in the commit
```
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/mr9m0lyqyy0kdm6ba8drjc8kl589yp8a-nping-rs-0.4.0-vendor.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-oZ6/m8yczRnvFXeMcXEBM6WgyDA23jnlV78vqIxU17M=
error: 1 dependencies of derivation '/nix/store/b22mj8lmynppyqxrn5xjkrm9np3a464h-nping-rs-0.4.0.drv' failed to build
```
