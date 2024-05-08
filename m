From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helmPlugins.helm-secrets: depends on non-free vault package
Date: Wed, 08 May 2024 13:27:12 +0000
Message-ID: <309976.c2100575958@nixpkgs.nixlore.dev>
In-Reply-To: <309976@nixpkgs.nixlore.dev>
References: <309976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309976#issuecomment-2100575958
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the vault license change, which sparked quite the outrage.

> Does helm-secrets really depend on vault? From the About section ...

you ask a question and follow with the answer, that's both rare and impressive ^^'' 
You can see it here:
https://github.com/NixOS/nixpkgs/blob/a10842c7f0343bad733d039c72cf15a6ca0d1eb4/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix#L32
I suggest you follow the recommendation and accept the new license for vault. If you dont need it, you can remove support for it as well from helm-secrets (but will require some nix skills though you can search the web for plenty of examples)
