From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keycloak: 26.1.4 -> 26.2.0
Date: Sat, 12 Apr 2025 19:29:16 +0000
Message-ID: <398102.c2799008510@nixpkgs.nixlore.dev>
In-Reply-To: <398102@nixpkgs.nixlore.dev>
References: <398102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398102#issuecomment-2799008510
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optimized build unfortunately breaks because of https://github.com/keycloak/keycloak/commit/332bf122f1af16b4187af5ecc3129bd63e504335 and the nix store. (issue https://github.com/keycloak/keycloak/issues/38893). That will unfortunately be hard without a source build, I suppose.
