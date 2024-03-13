From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gonamer: init at 0.0.2
Date: Wed, 13 Mar 2024 05:20:31 +0000
Message-ID: <295515.rc1522535968@nixpkgs.nixlore.dev>
In-Reply-To: <295515.patch.51677ad91c9f@nixpkgs.nixlore.dev>
References: <295515@nixpkgs.nixlore.dev> <295515.patch.51677ad91c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295515#discussion_r1522535968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gonamer/default.nix b/pkgs/by-name/go/gonamer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Media Renaming Tool";
> +    homepage = "https://github.com/Hacky-The-Sheep/gonamer";
> +    changelog = "https://github.com/Hacky-The-Sheep/gonamer/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Hacky-The-Sheep ];

`mainProgram` is missing
