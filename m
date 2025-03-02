From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beef: init at 0.43.5
Date: Sun, 02 Mar 2025 05:29:03 +0000
Message-ID: <344933.rc1976545187@nixpkgs.nixlore.dev>
In-Reply-To: <344933.patch.a0ec46b976d0@nixpkgs.nixlore.dev>
References: <344933@nixpkgs.nixlore.dev> <344933.patch.a0ec46b976d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344933#discussion_r1976545187
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beef/package.nix b/pkgs/by-name/be/beef/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    description = "High-performance multi-paradigm open source programming language with a focus on developer productivity";
> +    homepage = "https://www.beeflang.org/";
> +    license = lib.licenses.mit;
> +    mainProgram = "BeefBuild";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"

The `x86_64-darwin` is marked as broken in the line 88. But does it mean it supports the MacOS but only on `x86_64` architecture?
