From: "rohanssrao" <rohanssrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumafly: init at 3.2.0.0
Date: Sat, 27 Apr 2024 22:06:07 +0000
Message-ID: <306907.rc1581913868@nixpkgs.nixlore.dev>
In-Reply-To: <306907.rc1581908507@nixpkgs.nixlore.dev>
References: <306907@nixpkgs.nixlore.dev> <306907.rc1581908507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306907#discussion_r1581913868
X-GitHub-Login: rohanssrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    type = "Application";
> +    categories = [ "Game" ];
> +  })];
> +
> +  meta = with lib; {
> +    description = "A cross platform mod manager for Hollow Knight written in Avalonia";
> +    homepage = "https://themulhima.github.io/Lumafly/";
> +    license = licenses.gpl3;

Thanks, changed to `licenses.gpl3Plus` as per [the license in the repo](https://github.com/TheMulhima/Lumafly/blob/master/LICENSE#L639-L640).
