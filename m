From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Mon, 06 Jan 2025 06:28:56 +0000
Message-ID: <287593.rc1903726174@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1874720107@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1874720107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1903726174
X-GitHub-Login: av-gal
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

I went with what gets built upstream: Darwin. FreeBSD, Linux, and Windows.
