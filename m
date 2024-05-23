From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Thu, 23 May 2024 21:50:26 +0000
Message-ID: <313146.rc1612353113@nixpkgs.nixlore.dev>
In-Reply-To: <313146.rc1612342126@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.rc1612342126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1612353113
X-GitHub-Login: malteneuss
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

Done. Although i have no clue how that value is used or can/should be tested. Can you recommend a checklist/guide on all the things people should think about to avoid this back-and-forth?
