From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Fri, 06 Sep 2024 01:23:21 +0000
Message-ID: <339533.rc1746367117@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1746367117
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cato/default.nix b/pkgs/applications/networking/cato/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cato";
> +    homepage = "https://www.catonetworks.com/";
> +    license = licenses.unfree;
> +    maintainers = with lib.maintainers; [ yarektyshchenko ];

This is an invalid maintainer, even with your next commit. Please fix to `yarekt`, as per your choice of name.
