From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/keycloak: keycloak should run as non-root
Date: Sun, 06 Jul 2025 10:11:06 +0000
Message-ID: <422823.c3041283789@nixpkgs.nixlore.dev>
In-Reply-To: <422823@nixpkgs.nixlore.dev>
References: <422823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422823#issuecomment-3041283789
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean. All of the services are run as non-root users. The main one is run as the dynamic user `keycloak`.
