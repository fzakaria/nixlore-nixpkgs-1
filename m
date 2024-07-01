From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.kdenlive: init
Date: Mon, 01 Jul 2024 10:29:17 +0000
Message-ID: <323769.c2199788114@nixpkgs.nixlore.dev>
In-Reply-To: <323769@nixpkgs.nixlore.dev>
References: <323769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323769#issuecomment-2199788114
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also you should really be testing `kdePackages.kdenlive`.

Good to know, thanks! To be honest, I don't really know the difference. Can I read up on that somewhere?

And shouldn't the top level package then be `inherit (kdePackages) kdenlive;`?
