From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Thu, 29 Feb 2024 11:53:59 +0000
Message-ID: <271493.rc1507456933@nixpkgs.nixlore.dev>
In-Reply-To: <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1507456933
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    mv target/release/bundle/deb/*/data/usr/ $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Modern Chess Database";
> +    homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
> +    maintainers = [ maintainers.lcscosta ];
> +    license = licenses.gpl3;

this is a deprecated identifier; please use gpl3Plus or gpl3Only in accordance with whichever upstream went with
