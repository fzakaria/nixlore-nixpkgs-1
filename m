From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 11:55:27 +0000
Message-ID: <350078.rc1820654837@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#discussion_r1820654837
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -936,6 +936,11 @@ lib.mapAttrs mkLicense ({
>      fullName = "Microsoft Public License";
>    };
>  
> +  mvt = {
> +    fullName = "MVT License 1.1";
> +    url = "https://docs.mvt.re/en/latest/license/";
> +  };

There's no need to add a licenses.nix entry for a bespoke, non-free license.  Just set it to `licenses.unfree`.
