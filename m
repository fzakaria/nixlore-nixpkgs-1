From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Wed, 08 Nov 2023 09:08:11 +0000
Message-ID: <265783.c1801373177@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1801373177
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good overall. I assume you tested that the NixOS module works? (I don't have the setup to test)

Ye have tested, currently using a slightly older version of it in production [bitwarden-directory-connector.nix](https://gitlab.skynet.ie/compsoc1/skynet/nixos/-/blob/c27f1749a2b2a1e321b57f12edeedd6d4bcd98d2/applications/bitwarden/_bitwarden-directory-connector.nix)

I'll be replacing that with this when it gets merged in
