From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 19:50:44 +0000
Message-ID: <349470.rc1817919660@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817919660
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/jcommand/default.nix b/pkgs/by-name/ap/apkeditor/jcommand/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  REAndroidLibrary,
> +}:
> +
> +let
> +  self = REAndroidLibrary {
> +    pname = "jcommand";
> +    version = "2024-09-20";

The convention for unreleased unstable versions is `0-unstable-YYYY-MM-DD`
