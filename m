From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-max-2-fan-control: init at 1.0.0
Date: Fri, 10 Oct 2025 08:29:26 +0000
Message-ID: <366704.rc2418916890@nixpkgs.nixlore.dev>
In-Reply-To: <366704.rc2184125664@nixpkgs.nixlore.dev>
References: <366704@nixpkgs.nixlore.dev> <366704.rc2184125664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366704#discussion_r2418916890
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/win-max-2-fan-control/default.nix b/pkgs/tools/misc/win-max-2-fan-control/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "Fan control for GPD Win Max 2 under Linux ";
> +    homepage = "https://github.com/matega/win-max-2-fan-control";
> +    license = licenses.gpl3;
> +    mainProgram = "winmax2fancontrol";
> +    maintainers = with maintainers; [ voronind ];
> +    platforms = platforms.linux;
> +  };

Thank you.
