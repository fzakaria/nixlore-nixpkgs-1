From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-new-workspace: init at 0.1.5
Date: Fri, 24 Nov 2023 16:08:23 +0000
Message-ID: <269510.rc1404499544@nixpkgs.nixlore.dev>
In-Reply-To: <269510.r1748177283@nixpkgs.nixlore.dev>
References: <269510@nixpkgs.nixlore.dev> <269510.r1748177283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269510#discussion_r1404499544
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sway-new-workspace/default.nix b/pkgs/tools/wayland/sway-new-workspace/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command to create new Sway workpaces";
> +    homepage = "https://github.com/nzig/sway-new-workspace";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bbenno ];
> +    platforms = platforms.linux;
> +  };

`meta.mainProgram` should be set
