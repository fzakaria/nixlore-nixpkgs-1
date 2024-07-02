From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 02 Jul 2024 20:00:51 +0000
Message-ID: <324127.rc1663092269@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663092269
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +        --add-flags "app.main:app -k app.config.CustomUvicornWorker \
> +          -w \"\$MACHINE_LEARNING_WORKERS\" \
> +          -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
> +          -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\"
> +          --log-config-json $out/share/log_conf.json"
> +    '';
> +
> +    passthru = {

what is this used for?
