From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Fri, 18 Jul 2025 05:14:07 +0000
Message-ID: <417613.rc2214918279@nixpkgs.nixlore.dev>
In-Reply-To: <417613.patch.1b069079496c@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.patch.1b069079496c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2214918279
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2100,6 +2101,9 @@ mapAliases {
>    vocal = throw "'vocal' has been archived upstream. Consider using 'gnome-podcasts' or 'kasts' instead."; # Added 2025-04-12
>    void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
>    volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
> +  vtk_9 = throw "'vtk_9' has been removed, Consider using 'vtk' instead"; # Added 2025-06-18
> +  vtk_9_egl = throw "'vtk_9_egl' has been removed, Consider using 'vtk' instead"; # Added 2025-06-18
> +  vtk_9_withQt5 = throw "'vtk_9_withQt5' has been removed, Consider using 'vtkWithQt5' instead"; # Added 2025-06-18

Same for these.
