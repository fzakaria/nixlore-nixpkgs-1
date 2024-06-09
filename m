From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 07:04:02 +0000
Message-ID: <318101.rc1632188715@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1632135298@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1632135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1632188715
X-GitHub-Login: isabelroses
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

If this PR is still open in ~4 days, I'm happy to test on a RTX3060 to confirm.
