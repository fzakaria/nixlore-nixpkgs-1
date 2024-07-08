From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Mon, 08 Jul 2024 20:50:17 +0000
Message-ID: <325630.rc1669295201@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1669295201
X-GitHub-Login: jackyliu16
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

After a simple check, I found that [you wasn't a member of geospatial teams](https://github.com/NixOS/nixpkgs/blob/5a9be42754cee0d35d893cbed08737486e5f5e6d/maintainers/team-list.nix#L317) neither otb [wasn't a kind of project belong to the teams ](https://github.com/orgs/NixOS/projects/47/views/1).
Just dont add it if they doesn't claim it.
