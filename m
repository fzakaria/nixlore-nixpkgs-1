From: "naelstrof" <naelstrof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Fri, 07 Feb 2025 23:19:49 +0000
Message-ID: <379452.rc1947313996@nixpkgs.nixlore.dev>
In-Reply-To: <379452.rc1947289940@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.rc1947289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1947313996
X-GitHub-Login: naelstrof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  doCheck = false; # disabled because the tests don't work in a non-FHS compliant environment.
> +
> +  vendorHash = "sha256-A6u7bKI7eoptkjBuXoQlLYHkEVtrl8aNnBb65k1bFno=";
> +
> +  meta = {
> +    description = "Command-line itch.io helper";
> +    homepage = "http://itch.io";

Oh! I see, I found the relevant part in the manual. Thanks for the help! I've added the changelog meta element as requested.
