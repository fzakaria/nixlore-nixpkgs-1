From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Mon, 11 Mar 2024 15:28:47 +0000
Message-ID: <286805.c1988716469@nixpkgs.nixlore.dev>
In-Reply-To: <286805@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#issuecomment-1988716469
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could perhaps even move it into the nixpkgs tree, as that would help with transparency

Yes that would be much better than hiding it deep inside a setuphook. I can imagine this being useful in other places too. It almost seems worth adding to `mkDerivation`. It will auto-run `strip` on ELFs but it could also strip archives too.
