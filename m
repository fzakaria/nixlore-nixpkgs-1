From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Tue, 11 Nov 2025 02:38:13 +0000
Message-ID: <414558.rc2512628451@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2500066474@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2500066474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2512628451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6867,6 +6870,20 @@ with pkgs;
>  
>    vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
>  
> +  wild-wrapped =

This is discussed above. "Unwrapped" is the old precedent, but in a by-name world, and because I don't think Nixpkgs should overly biased towards its own use-cases.
