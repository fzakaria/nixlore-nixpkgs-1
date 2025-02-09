From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 19:19:01 +0000
Message-ID: <380265.rc1948220190@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948220190
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -48,65 +57,72 @@ let
> [...]
>    cargoDeps = rustPlatform.importCargoLock {
> -    # Upstream lock file after removing the registry variant of core-foundation-sys
> -    # and fixing the resulting errors by removing the other registry deps.
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> +      "cidre-0.4.0" = "sha256-FSpMC/kpTH10ncqRcJ+XJJ1yjgAc2U+mxLH9NTfLM3o=";
> +      "cpal-0.15.3" = "sha256-2Oo4igwjx9oZjikYEBfiVCD1Wl+D0LXgvVIHvYLQM+o=";
> +      "default_net-0.1.0" = "sha256-d5O8MRIj+aKP5J7vDCPgjO02E6dWfvBw4ThNf0FSn0Y=";

Can we use fetch cargo vendor instead?
