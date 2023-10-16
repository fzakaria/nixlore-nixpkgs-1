From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinact: init at 0.1.2
Date: Mon, 16 Oct 2023 17:48:34 +0000
Message-ID: <261397.rc1361051168@nixpkgs.nixlore.dev>
In-Reply-To: <261397.r1680625387@nixpkgs.nixlore.dev>
References: <261397@nixpkgs.nixlore.dev> <261397.r1680625387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261397#discussion_r1361051168
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pinact/default.nix b/pkgs/development/tools/misc/pinact/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Pin GitHub Actions versions";
> +    homepage = "https://github.com/suzuki-shunsuke/pinact";
> +    changelog = "https://github.com/suzuki-shunsuke/pinact/releases/tag/${src.rev}";
> +    license = licenses.mit;
> +    maintainers = [ ];
> +    mainProgram = "pinact";

The package should probably have a maintainer.
You can add yourself to [maintainers/maintainers-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix).
