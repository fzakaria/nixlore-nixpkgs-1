From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shh: init at 2025.4.12
Date: Sun, 13 Apr 2025 14:45:16 +0000
Message-ID: <396491.rc2041140043@nixpkgs.nixlore.dev>
In-Reply-To: <396491.rc2041110682@nixpkgs.nixlore.dev>
References: <396491@nixpkgs.nixlore.dev> <396491.rc2041110682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396491#discussion_r2041140043
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    homepage = "https://github.com/desbma/shh";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    mainProgram = "shh";
> +    maintainers = with maintainers; [
> +      erdnaxe
> +      kuflierl
> +    ];

@Aleksanaa Quick question: whats wrong with `meta = with lib; {` ?
Other packages seem to also use it.
