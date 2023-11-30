From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.17.4 -> 2.0.1
Date: Thu, 30 Nov 2023 08:52:05 +0000
Message-ID: <271025.rc1410345397@nixpkgs.nixlore.dev>
In-Reply-To: <271025.patch.e44b3f0c85d3@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev> <271025.patch.e44b3f0c85d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025#discussion_r1410345397
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    typing-extensions
> +  ] ++ httpx.optional-dependencies.http2;
> +
> +  pythonImportsCheck = [
> +    "gotenberg_client"
> +  ];
> +
> +  doChecks = false;

Please comment on why we need to disable tests.
