From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helmPlugins.helm-secrets: depends on non-free vault package
Date: Wed, 08 May 2024 01:43:42 +0000
Message-ID: <309976.c2099579907@nixpkgs.nixlore.dev>
In-Reply-To: <309976@nixpkgs.nixlore.dev>
References: <309976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309976#issuecomment-2099579907
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does helm-secrets really depend on vault? From the [About section](https://github.com/jkroepke/helm-secrets) it says:

> Store your secrets a cloud native secret manager like AWS SecretManager, Azure KeyVault or HashiCorp Vault and inject them inside value files or templates.

Which seems to indicate that it should be able to use any secret manager, not just vault.
