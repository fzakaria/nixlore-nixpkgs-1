From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP doesn't work with {CRYPT}
Date: Sat, 14 Dec 2024 10:56:25 +0000
Message-ID: <313224.c2543054834@nixpkgs.nixlore.dev>
In-Reply-To: <313224@nixpkgs.nixlore.dev>
References: <313224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313224#issuecomment-2543054834
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately that works :c I was hoping that it would use yescrypt then (as libxcrypt's default), but maybe i understood something wrong. I also tried to explicitly convince it to use yescrypt/sha512/bcrypt, but that didn't work either

Specifying yescrypt explicitly seems to work now as long as the salt length is divisible by 4 (no idea why it breaks otherwise). Can you confirm this?
