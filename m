From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-content-share: init at 31
Date: Fri, 04 Jul 2025 18:04:51 +0000
Message-ID: <421331.rc2185868730@nixpkgs.nixlore.dev>
In-Reply-To: <421331.rc2185714436@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev> <421331.rc2185714436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331#discussion_r2185868730
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Storing/sharing text/files in your local network with no setup on client devices";
> +    homepage = "https://github.com/Tanq16/local-content-share";
> +    license = lib.licenses.mit;
> +    mainProgram = "local-content-share";
> +    platforms = lib.platforms.linux;

No, just mark it as supported and see if it builds. You don't have to test it.
