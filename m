From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsequent-sparkling: init at 0-unstable-2024-03-07
Date: Thu, 14 Mar 2024 16:20:39 +0000
Message-ID: <295758.rc1525161339@nixpkgs.nixlore.dev>
In-Reply-To: <295758.patch.4da023fe6ae0@nixpkgs.nixlore.dev>
References: <295758@nixpkgs.nixlore.dev> <295758.patch.4da023fe6ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295758#discussion_r1525161339
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subsequent-sparkling/package.nix b/pkgs/by-name/su/subsequent-sparkling/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    install -Dm444 *.otf -t $out/share/fonts/opentype/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A manga font";

Try to expand a bit, like what kind of manga/what unique characteristics does it posses.
