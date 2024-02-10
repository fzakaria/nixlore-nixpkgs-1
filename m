From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-XT: 1.2.3 -> 1.3.1
Date: Sat, 10 Feb 2024 15:47:07 +0000
Message-ID: <286967.c1937047866@nixpkgs.nixlore.dev>
In-Reply-To: <286967@nixpkgs.nixlore.dev>
References: <286967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286967#issuecomment-1937047866
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon I'm not sure that this will help, but in order to test lv2 I just install it systemwise, so I don't have different versions of the same plugin in different locations. `nixos-rebuild test` is useful for that.
