From: "tmssngr" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Tue, 08 Apr 2025 08:57:20 +0000
Message-ID: <390039.rc2032729150@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2031724536@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2031724536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2032729150
X-GitHub-Login: tmssngr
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

Done.
