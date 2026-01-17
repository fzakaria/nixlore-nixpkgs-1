From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Sat, 17 Jan 2026 21:38:35 +0000
Message-ID: <374132.rc2701644580@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc2701504609@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc2701504609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r2701644580
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
> @@ -0,0 +1,214 @@
> [...]
> +            type = types.str;
> +            example = "/path/to/pepper_secret_file";
> +            description = ''
> +              The pepper secrets file for hashing secrets
> +
> +              To generate the pepper secret use `openssl rand -hex 64`.
> +            '';
> +          };

Yes it is have a look at https://github.com/Vencord/Vencloud/blob/d215e872782adfde0d25558d1fcb3343d26eac94/.env.example#L22-L27
