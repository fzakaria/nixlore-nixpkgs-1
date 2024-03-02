From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sat, 02 Mar 2024 15:02:48 +0000
Message-ID: <290363.rc1509989430@nixpkgs.nixlore.dev>
In-Reply-To: <290363.rc1509976420@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev> <290363.rc1509976420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#discussion_r1509989430
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -16,12 +21,22 @@ in {
>            Specifies the bind address on which the ollama server HTTP interface listens.
>          '';
>        };
> +      acceleration = lib.mkOption {

I'm not sure I understand what you are proposing. Are you saying that the ollama package can take `config` as a parameter? Or are you saying that the `acceleration` option should be split into `rocmSupport` and `cudaSupport`? Could you be more detailed?
