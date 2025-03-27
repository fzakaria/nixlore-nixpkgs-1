From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.reflex: 0.7.4a0 -> 0.7.5
Date: Thu, 27 Mar 2025 23:56:11 +0000
Message-ID: <392890.rc2017735172@nixpkgs.nixlore.dev>
In-Reply-To: <392890.rc2017306379@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev> <392890.rc2017306379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890#discussion_r2017735172
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +  pytestFlagsArray = [ "tests/" ];
> +
> +  pythonImportCheck = [ "granian" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

It is not

https://github.com/NixOS/nixpkgs/blob/65eda8168822f411fdda8fd34948ffcb65df16cd/pkgs/development/interpreters/python/mk-python-derivation.nix#L409-L416
