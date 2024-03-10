From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnome-online-accounts 3.48` is incompatible with `libxml2 2.12`
Date: Sun, 10 Mar 2024 16:59:10 +0000
Message-ID: <294711.c1987294353@nixpkgs.nixlore.dev>
In-Reply-To: <294711@nixpkgs.nixlore.dev>
References: <294711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294711#issuecomment-1987294353
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably cannot pin libxml since it is pretty pervasive in the closure. Cherry-picking is easy here: https://github.com/NixOS/nixpkgs/pull/294770
