From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: init at 0.6.1
Date: Sat, 30 Dec 2023 22:05:12 +0000
Message-ID: <277746.rc1438729050@nixpkgs.nixlore.dev>
In-Reply-To: <277746.rc1438721463@nixpkgs.nixlore.dev>
References: <277746@nixpkgs.nixlore.dev> <277746.rc1438721463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277746#discussion_r1438729050
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${lib.makeBinPath [ gocryptfs cryfs ]}"
> +    )
> +  '';
> +
> +  nativeBuildInputs = [
> +    desktop-file-utils
> +    meson

meson and ninja both are necessary for me to build cmake I might have forgotten to remove when copying some derivation to start from...
