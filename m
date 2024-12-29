From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpufetch: init at 0.25
Date: Sun, 29 Dec 2024 09:23:27 +0000
Message-ID: <366983.rc1899094131@nixpkgs.nixlore.dev>
In-Reply-To: <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
References: <366983@nixpkgs.nixlore.dev> <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366983#discussion_r1899094131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpufetch/package.nix b/pkgs/by-name/gp/gpufetch/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = {
> +    description = "Simple yet fancy GPU architecture fetching tool";
> +    homepage = "https://github.com/Dr-Noob/gpufetch";
> +    license = lib.licenses.gpl2Only;
> +    mainProgram = "gpufetch";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    platforms = [ "x86_64-linux" ];

Have you checked if this could work on `aarch64-linux` ?
