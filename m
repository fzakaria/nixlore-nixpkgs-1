From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-unit: init at 2.18.0
Date: Fri, 24 Nov 2023 09:35:41 +0000
Message-ID: <269583.rc1404137890@nixpkgs.nixlore.dev>
In-Reply-To: <269583.patch.c953c85b9ebd@nixpkgs.nixlore.dev>
References: <269583@nixpkgs.nixlore.dev> <269583.patch.c953c85b9ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269583#discussion_r1404137890
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-unit/package.nix b/pkgs/by-name/ni/nix-unit/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    wrapProgram "$out/bin/nix-unit" --prefix PATH : ${difftastic}/bin
> +  '';
> +
> +  meta = {
> +    description = "Nix unit test runner";
> +    homepage = "https://github.com/adisbladis/nix-unit";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ mic92 ];

Can you also add me here?
