From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sun, 03 Mar 2024 00:21:03 +0000
Message-ID: <290363.rc1510117461@nixpkgs.nixlore.dev>
In-Reply-To: <290363.rc1509976420@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev> <290363.rc1509976420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#discussion_r1510117461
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

I mostly understand now, but I'm a little confused about what `config` means when it's in a package vs in a nixos module. At least I'm assuming there's a difference, because when I [searched](https://search.nixos.org/options) for `rocm` and `cuda`, I didn't find anything relevant. I tried looking a little at the nixpkgs source, but I was unable to figure out the difference.

Could you explain how `config` is set for packages and where the value comes from, and how a user would override the default, or point me to any documentation on the topic? I tried looking for documentation, but was unable to find it myself.

Thank you for your help with this.
