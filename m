From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: install icon and desktop file
Date: Thu, 20 Feb 2025 17:39:32 +0000
Message-ID: <383703.rc1964073713@nixpkgs.nixlore.dev>
In-Reply-To: <383703@nixpkgs.nixlore.dev>
References: <383703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383703#discussion_r1964073713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -1,47 +1,56 @@
> [...]
> +        hash = "sha256-g5FFgv7w4Hs26GlUXCpV3VQjNrWd355vtxt6FD84DWg=";
> +      };
> +    }
> +    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
>  
>    buildInputs = [
>      libsecret
> +    copyDesktopItems

That goes to nativeBuildInputs
