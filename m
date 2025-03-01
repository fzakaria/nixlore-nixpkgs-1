From: "skrobul" <skrobul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystoneauth-websso: init at 0.2.0
Date: Sat, 01 Mar 2025 18:30:44 +0000
Message-ID: <386101.rc1976470760@nixpkgs.nixlore.dev>
In-Reply-To: <386101.rc1976464593@nixpkgs.nixlore.dev>
References: <386101@nixpkgs.nixlore.dev> <386101.rc1976464593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386101#discussion_r1976470760
X-GitHub-Login: skrobul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystoneauth-websso/default.nix b/pkgs/development/python-modules/keystoneauth-websso/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "keystoneauth_websso" ];
> +
> +  meta = with lib; {
> +    description = "WebSSO CLI support for OpenStack keystoneauth library";
> +    homepage = "https://github.com/vexxhost/keystoneauth-websso";

done
