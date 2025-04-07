From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Mon, 07 Apr 2025 17:51:51 +0000
Message-ID: <390039.rc2031724536@nixpkgs.nixlore.dev>
In-Reply-To: <390039.patch.3ac049fabe8e@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.patch.3ac049fabe8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2031724536
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    startupWMClass = "smartsynchronize";
> +    keywords = [
> +      "compare"
> +      "file manager"
> +    ];
> +  };
> +
> +  meta = {

Consider setting `meta.mainProgram`.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
