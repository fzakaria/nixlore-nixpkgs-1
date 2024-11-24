From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: init at 6.5
Date: Sun, 24 Nov 2024 20:59:32 +0000
Message-ID: <354732.rc1855534762@nixpkgs.nixlore.dev>
In-Reply-To: <354732.rc1853853724@nixpkgs.nixlore.dev>
References: <354732@nixpkgs.nixlore.dev> <354732.rc1853853724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354732#discussion_r1855534762
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchzip {
> +    stripRoot = false;
> +    url = "https://github.com/traccar/traccar/releases/download/v${version}/traccar-other-${version}.zip";
> +    hash = "sha256-XCG3G24oe/qR6LiMJASb9STOnyTCtw+2HigaPawcQvU=";
> +  };
> +
> +  installPhase = ''

:+1:
