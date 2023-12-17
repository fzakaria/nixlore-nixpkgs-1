From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.15.2 -> 0.16.0
Date: Sun, 17 Dec 2023 08:14:26 +0000
Message-ID: <274846.rc1429059838@nixpkgs.nixlore.dev>
In-Reply-To: <274846.patch.7a8c37d77e98@nixpkgs.nixlore.dev>
References: <274846@nixpkgs.nixlore.dev> <274846.patch.7a8c37d77e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274846#discussion_r1429059838
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -56,6 +56,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "A tool to easily manage python dependencies and environments";
>      homepage = "https://github.com/mitsuhiko/rye";
> +    changelog = "https://github.com/mitsuhiko/rye/releases/tag/${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ GaetanLepage ];

mainProgram = "rye";
