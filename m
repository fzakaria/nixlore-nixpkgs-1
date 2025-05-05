From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown: init at 0.1.1
Date: Mon, 05 May 2025 00:17:14 +0000
Message-ID: <404236.rc2072753036@nixpkgs.nixlore.dev>
In-Reply-To: <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev> <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236#discussion_r2072753036
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markitdown/magika.nix b/pkgs/tools/text/markitdown/magika.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [ "magika" ];
> +
> +  meta = with lib; {
> +    description = "Detect file content types with deep learning";
> +    homepage = "https://github.com/google/magika";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

add yourself as a maintainer or find a willing adopter
