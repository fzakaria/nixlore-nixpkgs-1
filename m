From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Tue, 09 Jul 2024 01:31:45 +0000
Message-ID: <325630.rc1669522726@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1669295201@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1669295201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1669522726
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +          --set OTB_APPLICATION_PATH "$out/lib/otb/applications"
> +    '';
> +
> +    meta = {
> +      description = "Orfeo ToolBox";
> +      homepage = "https://www.orfeo-toolbox.org/";
> +      license = lib.licenses.asl20;
> +      maintainers = with lib.maintainers; lib.teams.geospatial.members ++ [daspk04];

Thank @jackyliu16 !

As this is a geospatial package [c.f](https://github.com/imincik/geospatial-nix/issues/503#issue-2393462390), so I wasn't sure how to add it, basically I just followed structure of [gdal](https://github.com/NixOS/nixpkgs/blob/194846768975b7ad2c4988bdb82572c00222c0d7/pkgs/development/libraries/gdal/default.nix#L292). So I will remove it.
