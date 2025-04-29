From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Tue, 29 Apr 2025 10:46:22 +0000
Message-ID: <402789.rc2066038290@nixpkgs.nixlore.dev>
In-Reply-To: <402789.rc2066026444@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.rc2066026444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2066038290
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holod/package.nix b/pkgs/by-name/ho/holod/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      done
> +    done
> +  '';
> +
> +  meta = {
> +    description = "`holo` daemon that provides the routing protocols, tools and policies";
> +    homepage = "https://github.com/holo-routing/holo";
> +    teams = with lib.teams; [ ngi ];

yes. Doing this as part of the issues/tasks from the NGI team. @eljamm
