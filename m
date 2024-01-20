From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 23.0.1 -> 23.0.3
Date: Sat, 20 Jan 2024 21:13:34 +0000
Message-ID: <274478.c1902266436@nixpkgs.nixlore.dev>
In-Reply-To: <274478@nixpkgs.nixlore.dev>
References: <274478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274478#issuecomment-1902266436
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite late to the game but I'm experiencing issue with broken keycloak admin UI after upgrade. Admin console fails on JS error related to 403 `realms/master/protocol/openid-connect/login-status-iframe.html/init?client_id=security-admin-console` and subsequent `Uncaught undefined` exception in JS.

This is likely unrelated to the issue mentioned here in description but it still looks either like upstream issue or breaking change in nixos service. Do you want me to open new issue for it?
