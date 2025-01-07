From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Tue, 07 Jan 2025 14:35:50 +0000
Message-ID: <371217.rc1905547858@nixpkgs.nixlore.dev>
In-Reply-To: <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
References: <371217@nixpkgs.nixlore.dev> <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371217#discussion_r1905547858
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://sourceforge.net/projects/veroroute/";
> +    description = "Qt based electronics layout and routing application";
> +    longDescription = ''
> +      Qt based Veroboard, Perfboard, and PCB layout and routing application
> +    '';

Thanks for reviewing and for the suggestion. Could you elaborate on why this would be better, as I don't quite understand it. I think this information might be useful for potential users to decide whether the supported boards make the software useful for their layout and routing purposes.
