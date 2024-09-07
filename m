From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.10 -> 0.1.13
Date: Sat, 07 Sep 2024 20:32:02 +0000
Message-ID: <340344.rc1748941865@nixpkgs.nixlore.dev>
In-Reply-To: <340344.patch.49b369e78ac9@nixpkgs.nixlore.dev>
References: <340344@nixpkgs.nixlore.dev> <340344.patch.49b369e78ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340344#discussion_r1748941865
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -123,7 +123,7 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ tornax otavio oluceps ];
>      platforms = lib.platforms.unix;
> -    changelog = "https://github.com/raphamorim/rio/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/raphamorim/rio/blob/v${version}/docs/releases.md";

Wait, shouldn't that be https://github.com/raphamorim/rio/blob/main/docs/docs/releases.md ?
