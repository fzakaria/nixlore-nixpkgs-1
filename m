From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:49:03 +0000
Message-ID: <385145.rc1986342247@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986342247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,110 @@
> [...]
> +
> +You can also eschew the config file entirely and pass everything
> +to OpenCloud via environment variables. For this make use of
> +[`services.opencloud.environment`][mod-env] for non-sensitive values, and
> +[`services.opencloud.environmentFile`][mod-envFile] for sensitive values.
> +
> +Configuration in (`services.opencloud.environment`)[mod-env] overrides those
> +from [`services.opencloud.environmentFile`][mod-envFile] and will have highest

I am not sure what the default priority in systemd is but we should not change that to make things less confusing.
