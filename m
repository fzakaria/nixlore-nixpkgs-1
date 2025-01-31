From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 31 Jan 2025 17:28:12 +0000
Message-ID: <365218.rc1937647092@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1934325284@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1934325284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1937647092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "archtika";
> +      description = "Group under which archtika runs.";
> +    };
> +
> +    databaseName = mkOption {

see the description of https://search.nixos.org/options?channel=unstable&show=services.postgresql.ensureUsers.*.ensureDBOwnership&from=0&size=50&sort=relevance&type=packages&query=services.postgresql.ens and the other ensure options.
