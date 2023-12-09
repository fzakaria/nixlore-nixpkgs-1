From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Sat, 09 Dec 2023 11:55:09 +0000
Message-ID: <268055.rc1421408560@nixpkgs.nixlore.dev>
In-Reply-To: <268055.patch.38fe5aa51199@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.patch.38fe5aa51199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1421408560
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/when/package.nix b/pkgs/by-name/wh/when/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +     runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "when";
> +    platforms   = platforms.all;
> +    license     = licenses.gpl2Only;
> +    maintainers = with maintainers; [ vonixxx ];

Please sort the meta attributes alphabetically
