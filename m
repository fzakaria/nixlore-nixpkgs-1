From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: Follow contribution guidelines for `meta.description`
Date: Wed, 31 Jul 2024 10:56:53 +0000
Message-ID: <331256.rc1698314641@nixpkgs.nixlore.dev>
In-Reply-To: <331256.patch.aa951ab1231c@nixpkgs.nixlore.dev>
References: <331256@nixpkgs.nixlore.dev> <331256.patch.aa951ab1231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331256#discussion_r1698314641
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -135,7 +135,7 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    meta = {
> -    description = "Full-stack of open-webui. open-webui is a user-friendly WebUI for LLMs (Formerly Ollama WebUI)";
> +    description = "Provides a comprehensive suite for LLMs with a user-friendly interface.";

Almost there:
> *Not end with a period (or any punctuation for that matter).*
```suggestion
    description = "Provides a comprehensive suite for LLMs with a user-friendly interface";
```
