From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03, kwalletcli: autoformat
Date: Mon, 16 Jun 2025 09:40:12 +0000
Message-ID: <344299.c2975835142@nixpkgs.nixlore.dev>
In-Reply-To: <344299@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299#issuecomment-2975835142
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify - I'm not saying "don't add it to nixpkgs" but use `runCommandLocal` to just always build locally rather than asking the caches for it.
