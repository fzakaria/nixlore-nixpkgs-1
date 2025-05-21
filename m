From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Wed, 21 May 2025 21:50:42 +0000
Message-ID: <407778.rc2101227766@nixpkgs.nixlore.dev>
In-Reply-To: <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2101227766
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchurl,
> +}:
> +stdenv.mkDerivation {
> +  pname = "serenityos-emoji-font";
> +  version = "1.0";
> +  src = fetchurl {
> +    url = "https://linusg.github.io/serenityos-emoji-font/SerenityOS-Emoji.ttf";
> +    hash = "sha256-V4lBNZNyr9hS/kMIWkSuLv+Av7xH9jXBjRofVOYeQ6I=";

```suggestion
    hash = "sha256-JLKQni7I8bRLEeajz3Oiev6n75GJdLxo4Yo8j5avs3w=";
```
