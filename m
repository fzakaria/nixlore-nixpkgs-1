From: "mr360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Thu, 07 Dec 2023 06:10:13 +0000
Message-ID: <271392.rc1418430760@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1414597650@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1414597650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1418430760
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://containers.dev";
> +    description = "A reference implementation for the specification that can create and configure a dev container from a devcontainer.json";
> +    license = licenses.mit;
> +    platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);
> +    maintainers = with maintainers; [ mr360 ];

Certainly! Currently busy with work, but will get to it over the weekend. I've also added you as a collaborator to this repo. Feel free to implement the changes sooner if you wish :-)
