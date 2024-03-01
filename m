From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-tui: init at 0.3.0
Date: Fri, 01 Mar 2024 10:49:26 +0000
Message-ID: <291476.rc1508820718@nixpkgs.nixlore.dev>
In-Reply-To: <291476.rc1506771836@nixpkgs.nixlore.dev>
References: <291476@nixpkgs.nixlore.dev> <291476.rc1506771836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291476#discussion_r1508820718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roon-tui/package.nix b/pkgs/by-name/ro/roon-tui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A Roon Remote for the terminal";
> +    homepage = "https://github.com/TheAppgineer/roon-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ MichaelCDormann ];
> +    platforms = [ "x86_64-linux" ];

The approach is to set this to all platforms that theoretical work, like all linux and then see what other users report and what the CI is telling us.
