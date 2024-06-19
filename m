From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Wed, 19 Jun 2024 16:12:16 +0000
Message-ID: <318101.rc1646477049@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1632135298@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1632135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1646477049
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +        --set-key="Keywords" --set-value="git;" \
> +        --set-key="StartupWMClass" --set-value="GitButler" \
> +        $out/share/applications/git-butler.desktop
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';
> +

@isabelroses Could you test this?
