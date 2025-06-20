From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 20 Jun 2025 10:14:51 +0000
Message-ID: <415090.c2990753759@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2990753759
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get your point. Would it be better if the first commit were to set a priority value of `0` for **all** (`requiredPackages` and `config.environment.systemPackages`) packages? And the second commit were to set `options.environment.ignoreCollisions.default` to `false`?

I'll also work on finding and resolving as many conflicts as I can.
