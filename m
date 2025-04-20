From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.10.0
Date: Sun, 20 Apr 2025 03:00:59 +0000
Message-ID: <399843.rc2051622806@nixpkgs.nixlore.dev>
In-Reply-To: <399843.rc2051617202@nixpkgs.nixlore.dev>
References: <399843@nixpkgs.nixlore.dev> <399843.rc2051617202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399843#discussion_r2051622806
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  '';
> +
> +  extraBuildCommands = ''
> +    mkdir -p $out/opt/defold
> +    tar -xzf ${src} --strip-components=1 -C $out/opt/defold
> +  '';
> +
> +  meta = with lib; {

Done.
