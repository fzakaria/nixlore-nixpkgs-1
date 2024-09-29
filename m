From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] superhtml: init at 0.5.0
Date: Sun, 29 Sep 2024 14:21:59 +0000
Message-ID: <343878.rc1780056982@nixpkgs.nixlore.dev>
In-Reply-To: <343878.rc1780044226@nixpkgs.nixlore.dev>
References: <343878@nixpkgs.nixlore.dev> <343878.rc1780044226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343878#discussion_r1780056982
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superhtml/package.nix b/pkgs/by-name/su/superhtml/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "HTML Language Server and Templating Language Library";
> +    homepage = "https://github.com/kristoff-it/superhtml";
> +    license = lib.licenses.mit;
> +    mainProgram = "superhtml";
> +    maintainers = with lib.maintainers; [ petertriho ];

@wegank Oops, thank you. Fixed
