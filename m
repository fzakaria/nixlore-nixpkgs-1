From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sun, 11 May 2025 12:41:29 +0000
Message-ID: <406125.rc2083514099@nixpkgs.nixlore.dev>
In-Reply-To: <406125.patch.c6144830fde8@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev> <406125.patch.c6144830fde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#discussion_r2083514099
X-GitHub-Login: emilazy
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

I see no signs of MIT here, before or after. The old contributions to the project are `BSD-3-Clause`, but I’m not sure it makes sense to record that given that the requirements of the new licence are a strict superset.
