From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicy-parser-generator: 1.10.1 -> 1.11.0
Date: Wed, 07 Aug 2024 14:15:20 +0000
Message-ID: <331405.c2273584410@nixpkgs.nixlore.dev>
In-Reply-To: <331405@nixpkgs.nixlore.dev>
References: <331405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331405#issuecomment-2273584410
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one of the darwin ofbogr builders are failing, but for some reason i can't see any darwin builds on hydra to compare with? I assume this is because `meta.platforms` is unset
