From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blastem: init at 0.6.2-unstable-2024-03-31
Date: Thu, 04 Apr 2024 00:32:37 +0000
Message-ID: <301312.rc1550676099@nixpkgs.nixlore.dev>
In-Reply-To: <301312.rc1550667825@nixpkgs.nixlore.dev>
References: <301312@nixpkgs.nixlore.dev> <301312.rc1550667825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301312#discussion_r1550676099
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blastem/package.nix b/pkgs/by-name/bl/blastem/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  meta = {
> +    description = "The fast and accurate Genesis emulator";
> +    homepage = "https://www.retrodev.com/blastem/";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ tomasajt ];

Fixed :)
