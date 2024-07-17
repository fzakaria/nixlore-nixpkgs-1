From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objects-rotator: init at 0.1.40
Date: Wed, 17 Jul 2024 15:37:32 +0000
Message-ID: <327943.rc1681274630@nixpkgs.nixlore.dev>
In-Reply-To: <327943.patch.bd1d3215a037@nixpkgs.nixlore.dev>
References: <327943@nixpkgs.nixlore.dev> <327943.patch.bd1d3215a037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327943#discussion_r1681274630
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objects-rotator/package.nix b/pkgs/by-name/ob/objects-rotator/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Objects Rotator is a handy app designed to display and rotate 3D objects efficiently ";
> +    homepage = "https://github.com/KacperMachaj1/ObjectsRotator";
> +    license = licenses.eupl12;
> +    platforms = lib.platforms.all;
> +    maintainers = [maintainers.samemrecebi];
> +  };
> +
> +  buildInputs = [

Gcc should not be needed here, the stdenv i cludes it
