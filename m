From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nextjs ollama llm UI frontend for Ollama
Date: Thu, 23 May 2024 21:32:14 +0000
Message-ID: <313146.rc1612333588@nixpkgs.nixlore.dev>
In-Reply-To: <313146.rc1612301758@nixpkgs.nixlore.dev>
References: <313146@nixpkgs.nixlore.dev> <313146.rc1612301758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313146#discussion_r1612333588
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -616,6 +616,7 @@ in {
>    # TODO: put in networking.nix after the test becomes more complete
>    networkingProxy = handleTest ./networking-proxy.nix {};
>    nextcloud = handleTest ./nextcloud {};
> +  nextjs-ollama-llm-ui = handleTest ./nextjs-ollama-llm-ui.nix {};

Done
