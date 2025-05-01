From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignition: init at 1.1.3
Date: Thu, 01 May 2025 15:18:48 +0000
Message-ID: <385228.rc2070397321@nixpkgs.nixlore.dev>
In-Reply-To: <385228.rc2070289947@nixpkgs.nixlore.dev>
References: <385228@nixpkgs.nixlore.dev> <385228.rc2070289947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385228#discussion_r2070397321
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Manage your startup apps and scripts on Freedesktop Linux distros";
> +    homepage = "https://github.com/flattool/ignition";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    mainProgram = "ignition";

Thanks
