From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Thu, 23 May 2024 21:53:18 +0000
Message-ID: <313146.rc1612356350@nixpkgs.nixlore.dev>
In-Reply-To: <313146.rc1612342126@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.rc1612342126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1612356350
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

No I don't but it would be super great to do. Thanks for your patience and for all the changes, I don't have anything else to add here.
