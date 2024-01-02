From: "running-grass" <running-grass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Tue, 02 Jan 2024 06:45:48 +0000
Message-ID: <278201.rc1439186974@nixpkgs.nixlore.dev>
In-Reply-To: <278201.rc1439185181@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.rc1439185181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1439186974
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = pkgs.codeium.meta // {
> +    description = "Free, ultrafast Copilot alternative for Emacs";
> +    homepage = "https://github.com/Exafunction/codeium.el";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ running-grass ];
> +    platforms = pkgs.codeium.meta.platforms;

I need to separate it to avoid resetting unnecessary attributes
