From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 04:29:28 +0000
Message-ID: <349169.rc1804086303@nixpkgs.nixlore.dev>
In-Reply-To: <349169.rc1803939150@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev> <349169.rc1803939150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169#discussion_r1804086303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    fi
> +
> +    $out/bin/nixedit --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fndov/nixedit";
> +    description = "A NixOS Multipurpose CLI/TUI Utility";

Honestly it's an insult that I have to tell you this again: https://github.com/NixOS/nixpkgs/pull/349119#discussion_r1803921774
