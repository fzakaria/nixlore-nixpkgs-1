From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sun, 02 Jun 2024 08:20:10 +0000
Message-ID: <316394.c2143746942@nixpkgs.nixlore.dev>
In-Reply-To: <316394@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#issuecomment-2143746942
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, I am indeed more interested in the problem of the lack of a unified structure for several derivations that share the same attribute. The solution in this PR is just a temporary one that I came up with. Maybe we will eventually use a predefined by-name entrance (such as packages.nix, builder.nix, or some other structure?) to achieve this.
