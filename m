From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sun, 04 May 2025 03:20:03 +0000
Message-ID: <384691.rc2072509925@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2072509925
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -48,6 +49,7 @@ let
>  
>          nativeBuildInputs = [
>            cmake
> +          ninja

Are there any advantages over what the build system is using by default? I mean, it's just the generator. There shouldn't be compatibility issues without ninja. So.. I can't see anything. Please remove this commit and let's rather revisit in a dedicated PR.
