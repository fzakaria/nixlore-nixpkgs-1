From: "e-v-o-l-v-e" <e-v-o-l-v-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-content-share: init at 31
Date: Fri, 04 Jul 2025 17:24:54 +0000
Message-ID: <421331.rc2185829933@nixpkgs.nixlore.dev>
In-Reply-To: <421331.rc2185714436@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev> <421331.rc2185714436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331#discussion_r2185829933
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

I suppose you want me to use the binary so it's usable on macOS ? problem is i don't have a mac so i can't test it.
I though that building from source was better than using binary, even though I don't know a lot about all this
