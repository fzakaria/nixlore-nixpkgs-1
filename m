From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: fix soname of libgerbil on darwin
Date: Tue, 12 Dec 2023 18:57:34 +0000
Message-ID: <273803.c1852631159@nixpkgs.nixlore.dev>
In-Reply-To: <273803@nixpkgs.nixlore.dev>
References: <273803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273803#issuecomment-1852631159
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, modulo doing it The Right Way™ with respect to how nixpkgs expects you to `fixDarwinDylibNames` or not.
