From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sieve (dovecot/pigeonhole) script fails after updating
Date: Wed, 07 Feb 2024 05:42:34 +0000
Message-ID: <286859.c1931328252@nixpkgs.nixlore.dev>
In-Reply-To: <286859@nixpkgs.nixlore.dev>
References: <286859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286859#issuecomment-1931328252
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe sieve.extensions should be set to dovecot's default value (haven't checked what that is yet) so you can add to it like in this config.
