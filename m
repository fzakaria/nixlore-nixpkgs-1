From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP doesn't work with {CRYPT}
Date: Mon, 20 May 2024 20:31:46 +0000
Message-ID: <313224.c2121160196@nixpkgs.nixlore.dev>
In-Reply-To: <313224@nixpkgs.nixlore.dev>
References: <313224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313224#issuecomment-2121160196
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that works :c
I was hoping that it would use yescrypt then (as libxcrypt's default), but maybe i understood something wrong. I also tried to explicitly convince it to use yescrypt/sha512/bcrypt, but that didn't work either
