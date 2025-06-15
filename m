From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oku: init at 0.1.1
Date: Sun, 15 Jun 2025 14:26:22 +0000
Message-ID: <416833.rc2148132131@nixpkgs.nixlore.dev>
In-Reply-To: <416833.rc2147454199@nixpkgs.nixlore.dev>
References: <416833@nixpkgs.nixlore.dev> <416833.rc2147454199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416833#discussion_r2148132131
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Browser for the Oku Network and Peer-to-peer sites";
> +    homepage = "https://github.com/okubrowser/oku";
> +    changelog = "https://github.com/OkuBrowser/oku/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];

Oh yes. I apologize. I always forget!
