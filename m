From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-preview: init at 0.9.0
Date: Sat, 18 Nov 2023 11:00:12 +0000
Message-ID: <267362.rc1398188371@nixpkgs.nixlore.dev>
In-Reply-To: <267362.patch.b9e775389517@nixpkgs.nixlore.dev>
References: <267362@nixpkgs.nixlore.dev> <267362.patch.b9e775389517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267362#discussion_r1398188371
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst-preview/default.nix b/pkgs/tools/typesetting/typst-preview/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  prePatch = ''
> +    mkdir -p addons/vscode/out/frontend
> +    cp -R ${frontend}/* addons/vscode/out/frontend/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Preview your Typst files in vscode";
> +    homepage = "https://github.com/Enter-tainer/typse-preview";

I just noticed this typo :(
