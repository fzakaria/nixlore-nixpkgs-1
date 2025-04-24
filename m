From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Thu, 24 Apr 2025 06:51:55 +0000
Message-ID: <401219.rc2057671642@nixpkgs.nixlore.dev>
In-Reply-To: <401219.rc2056929827@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev> <401219.rc2056929827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#discussion_r2057671642
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "General purpose utility classes and functions for the Gazebo libraries";
> +    homepage = "https://github.com/gazebosim/gz-utils";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ guelakais ]; # Add yourself if you're maintaining this
> +  };

done
