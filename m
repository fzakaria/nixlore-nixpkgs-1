From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php83.extensions.soap: Re-enable tests
Date: Tue, 27 Aug 2024 09:00:58 +0000
Message-ID: <337665.rc1732431850@nixpkgs.nixlore.dev>
In-Reply-To: <337665.patch.f880a547842b@nixpkgs.nixlore.dev>
References: <337665@nixpkgs.nixlore.dev> <337665.patch.f880a547842b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337665#discussion_r1732431850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -712,6 +713,7 @@ in {
>                excludes = [ "NEWS" ];
>              })
>            ];
> +          env.SKIP_ONLINE_TESTS = true;

It might make sense to set this by default in `mkExtension`.
