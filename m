From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matlab-language-server: init at 1.1.6
Date: Sun, 03 Dec 2023 10:43:12 +0000
Message-ID: <271823.rc1413045210@nixpkgs.nixlore.dev>
In-Reply-To: <271823.rc1413041309@nixpkgs.nixlore.dev>
References: <271823@nixpkgs.nixlore.dev> <271823.rc1413041309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271823#discussion_r1413045210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matlab-language-server/package.nix b/pkgs/by-name/ma/matlab-language-server/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  npmBuildScript = "package";
> +
> +  meta = {
> +    description = "Language Server for MATLAB® code";
> +    homepage = "https://github.com/mathworks/MATLAB-language-server";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ doronbehar ];

> mainProgram

Done, thanks.
