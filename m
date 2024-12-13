From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Fri, 13 Dec 2024 22:03:08 +0000
Message-ID: <341239.rc1884590895@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1884041458@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1884041458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1884590895
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
> +    '';
> +    homepage = "https://github.com/bluescan/tacent";
> +    changelog = "https://github.com/bluescan/tacent/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ PopeRigby ];
> +    platforms = lib.platforms.linux;
> +  };

I'll report the issue upstream, and add this for now.
