From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown: init at 0.1.1
Date: Mon, 05 May 2025 00:16:34 +0000
Message-ID: <404236.rc2072752883@nixpkgs.nixlore.dev>
In-Reply-To: <404236.patch.493ae6b5a90d@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev> <404236.patch.493ae6b5a90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236#discussion_r2072752883
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markitdown/default.nix b/pkgs/tools/text/markitdown/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  pythonImportsCheck = [ "markitdown" ];
> +
> +  meta = with lib; {
> +    description = "Lightweight Python utility for converting various files to Markdown";
> +    homepage = "https://github.com/microsoft/markitdown";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];  # Add your GitHub username here when submitting to nixpkgs

add yourself as a maintainer or find a willing adopter
