From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Thu, 23 May 2024 21:41:08 +0000
Message-ID: <313146.rc1612342126@nixpkgs.nixlore.dev>
In-Reply-To: <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.patch.8a05b4f8d4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1612342126
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ollamaUrl ? "http://127.0.0.1:11434",
> +  ...
> +}:
> +
> +let
> +  version = "1.0.1";
> +in
> +buildNpmPackage {

Last thing, you can add in passthru your new nixosTest and we're done.
