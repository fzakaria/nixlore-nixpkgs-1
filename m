From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: add `environmentFile` option
Date: Wed, 02 Jul 2025 12:50:19 +0000
Message-ID: <421759.c3027764666@nixpkgs.nixlore.dev>
In-Reply-To: <421759@nixpkgs.nixlore.dev>
References: <421759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421759#issuecomment-3027764666
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this solution is ok, but the standard way to handle programs with secrets and settings mixed in the same configuration file is to add an `environmentFile` option, pass it to systemd and use something like `envsubst` to splice the secrets in the service `preStart`.
> 
> This pattern is somewhat recent, but is well enstablished: look for `envsubst` in nixos/modules/services for examples. I wanted to implement this for monero too, but never got around doing it.

Sure, let me take a look
