From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sun, 11 May 2025 16:40:51 +0000
Message-ID: <406125.rc2083569353@nixpkgs.nixlore.dev>
In-Reply-To: <406125.rc2083514099@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev> <406125.rc2083514099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#discussion_r2083569353
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -207,7 +208,10 @@ python312.pkgs.buildPythonApplication rec {
>      changelog = "https://github.com/open-webui/open-webui/blob/${src.tag}/CHANGELOG.md";
>      description = "Comprehensive suite for LLMs with a user-friendly WebUI";
>      homepage = "https://github.com/open-webui/open-webui";
> -    license = lib.licenses.mit;
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.open-webui
> +    ];

That's indeed a mistake, going to fix it now.
