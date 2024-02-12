From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oil: rename to oil-python, oil: init at 0.20.0
Date: Mon, 12 Feb 2024 16:15:56 +0000
Message-ID: <284046.rc1486425572@nixpkgs.nixlore.dev>
In-Reply-To: <284046.patch.d339fffc7d51@nixpkgs.nixlore.dev>
References: <284046@nixpkgs.nixlore.dev> <284046.patch.d339fffc7d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284046#discussion_r1486425572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oil/package.nix b/pkgs/by-name/oi/oil/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = {
> +    description = "A new unix shell";
> +    homepage = "https://www.oilshell.org/";
> +
> +    license = with lib.licenses; [
> +      psfl # Includes a portion of the python interpreter and standard library

Even the C++ version?
