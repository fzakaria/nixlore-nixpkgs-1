From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: v0.0.28 -> v0.0.29
Date: Wed, 06 Dec 2023 15:17:00 +0000
Message-ID: <272322.rc1417493273@nixpkgs.nixlore.dev>
In-Reply-To: <272322.rc1417492001@nixpkgs.nixlore.dev>
References: <272322@nixpkgs.nixlore.dev> <272322.rc1417492001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272322#discussion_r1417493273
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -112,7 +112,11 @@ rustPlatform.buildRustPackage rec {
>      description = "A hardware-accelerated GPU terminal emulator powered by WebGPU";
>      homepage = "https://raphamorim.io/rio";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ otavio oluceps ];
> +    maintainers = with lib.maintainers; [

I... don't understand what you mean. I though with "split" you meant "split the list into several lines".
