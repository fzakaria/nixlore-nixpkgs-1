From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Mon, 06 Jan 2025 10:07:02 +0000
Message-ID: <287593.rc1903956604@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1874720107@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1874720107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1903956604
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = {
> +    description = "Modern, easy to use download automation for torrents and usenet";
> +    license = lib.licenses.gpl2Plus;
> +    homepage = "https://autobrr.com/";
> +    maintainers = with lib.maintainers; [ av-gal ];
> +    mainProgram = "autobrr";
> +  };

I'm not sure whether only the tested platforms or the platforms supported by upstream should go here, it's inconsistent in many other packages too. This looks fine :)
