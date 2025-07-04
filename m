From: "e-v-o-l-v-e" <e-v-o-l-v-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-content-share: init at 31
Date: Fri, 04 Jul 2025 18:29:45 +0000
Message-ID: <421331.rc2185916174@nixpkgs.nixlore.dev>
In-Reply-To: <421331.rc2185714436@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev> <421331.rc2185714436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331#discussion_r2185916174
X-GitHub-Login: e-v-o-l-v-e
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

nice, I didn't even think about it, it builds !
