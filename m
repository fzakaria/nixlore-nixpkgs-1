From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 31 May 2024 08:36:11 +0000
Message-ID: <311459.rc1621972401@nixpkgs.nixlore.dev>
In-Reply-To: <311459.r2090188750@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev> <311459.r2090188750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1621972401
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixpkgs-manual/options-json.nix b/pkgs/by-name/ni/nixpkgs-manual/options-json.nix
> @@ -0,0 +1,39 @@
> [...]
> +  optionsDoc = nixosOptionsDoc {
> +    inherit (modules) options;
> +    inherit transformOptions;
> +    documentType = "none";
> +  };
> +in
> +
> +optionsDoc

the name of the file might be a bit misleading. It doesn't (strictly) return a json.
