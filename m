From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Fri, 01 Dec 2023 10:47:11 +0000
Message-ID: <269358.rc1411927295@nixpkgs.nixlore.dev>
In-Reply-To: <269358.patch.81e1f42ca5e6@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.patch.81e1f42ca5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1411927295
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    wrapQtApp "$out/bin/linien"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Graphical user interface of the Linien spectroscopy lock application";
> +    homepage = "https://github.com/linien-org/linien";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.fsagbuya ];

Please add me as maintainer :) I used this program in an experiment a few times and I plan to do it in the future. Add me as a maintainer to all new packages.
