From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 12:51:01 +0000
Message-ID: <388091.rc1986072037@nixpkgs.nixlore.dev>
In-Reply-To: <388091.patch.abec506bd89b@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.patch.abec506bd89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986072037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308125101.xYu7yXgSbRPLkcZsvH6TWR8LaBNf3JDlO6Mv_-ZejPk@z>

> diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +
> +  # TODO: remove these when 1.2.1 is released
> +  patches = [
> +    ./fix-symlinks.patch
> +    (fetchpatch {
> +      url = "https://github.com/smuellerDD/leancrypto/commit/66f1865f97ad13257fdbb16d4404f4abb9830a53.patch";
> +      sha256 = "sha256-2KJl7GkV8k8J6nIVpWSERBhdlV6EFXau5c6Byj+EjUk=";

This should be hash like above
