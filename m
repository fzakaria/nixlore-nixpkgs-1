From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: Improve performance
Date: Tue, 14 Nov 2023 11:45:50 +0000
Message-ID: <267309.c1810053281@nixpkgs.nixlore.dev>
In-Reply-To: <267309@nixpkgs.nixlore.dev>
References: <267309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267309#issuecomment-1810053281
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't (and shouldn't) the `inherit` thing` be done as an optimization in the interpreter? That way all Nix files would benefit from it.
