From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitsnpicas: init at 2.1
Date: Tue, 10 Jun 2025 18:03:38 +0000
Message-ID: <409810.rc2138498478@nixpkgs.nixlore.dev>
In-Reply-To: <409810.rc2123923054@nixpkgs.nixlore.dev>
References: <409810@nixpkgs.nixlore.dev> <409810.rc2123923054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409810#discussion_r2138498478
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitsnpicas/package.nix b/pkgs/by-name/bi/bitsnpicas/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      --replace-fail 'Exec=java -jar /usr/local/lib/bitsnpicas.jar' "Exec=$out/bin/bitsnpicas" \
> +      --replace-fail 'Icon=/usr/share' "Icon=$out/share"
> +    substituteInPlace "$out/share/applications/mapedit.desktop" \
> +      --replace-fail 'Exec=java -jar /usr/local/lib/mapedit.jar' "Exec=$out/bin/mapedit" \
> +      --replace-fail 'Icon=/usr/share' "Icon=$out/share"
> +    substituteInPlace "$out/share/applications/keyedit.desktop" \
> +      --replace-fail 'Exec=java -jar /usr/local/lib/keyedit.jar' "Exec=$out/bin/keyedit" \
> +      --replace-fail 'Icon=/usr/share' "Icon=$out/share"

Updated in https://github.com/NixOS/nixpkgs/compare/7fa9b2138b1803140d6afd57067b56167b52a6c1..99ccbf86dee1e54294297e8f8acf5bc1f7af4220
