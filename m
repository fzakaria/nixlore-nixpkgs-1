From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lua-resty-openssl can't load openssl
Date: Mon, 13 May 2024 08:07:55 +0000
Message-ID: <310052.c2106915272@nixpkgs.nixlore.dev>
In-Reply-To: <310052@nixpkgs.nixlore.dev>
References: <310052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310052#issuecomment-2106915272
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it uses ffi, it means it expects to work with luajit only no ? is luaffi officially supported ?
If you add openssl to propagatedInputs, does it work ? 
If you could open a PR which adds a test for lua-resty-openssl, I could have a look (even if test fails).
