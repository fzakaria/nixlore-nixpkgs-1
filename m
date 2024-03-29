From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Fri, 29 Mar 2024 14:51:41 +0000
Message-ID: <297572.rc1544592664@nixpkgs.nixlore.dev>
In-Reply-To: <297572.rc1536755119@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.rc1536755119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1544592664
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-RYJM/wGVWqIRZzHLUtUZ5mKUrUftDVaOwS1f/EpW6Tk=";
> +  };
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    echo "#!/${stdenvNoCC.shell}

i changed it to use makeWrapper and also added an icon and desktop file
