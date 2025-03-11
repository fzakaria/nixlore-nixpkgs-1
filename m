From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-color-output: init at 2.5.1
Date: Tue, 11 Mar 2025 17:21:16 +0000
Message-ID: <384824.rc1989795509@nixpkgs.nixlore.dev>
In-Reply-To: <384824.rc1989300220@nixpkgs.nixlore.dev>
References: <384824@nixpkgs.nixlore.dev> <384824.rc1989300220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384824#discussion_r1989795509
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  meta = {
> +    description = "Add color to the Docker CLI";
> +    mainProgram = "docker-color-output";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/devemio/docker-color-output";

You forgot this ;)
