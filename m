From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aircrack-ng: refactor
Date: Wed, 10 Apr 2024 11:44:27 +0000
Message-ID: <301105.rc1559294516@nixpkgs.nixlore.dev>
In-Reply-To: <301105.patch.ad7afa95c63b@nixpkgs.nixlore.dev>
References: <301105@nixpkgs.nixlore.dev> <301105.patch.ad7afa95c63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301105#discussion_r1559294516
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aircrack-ng/default.nix b/pkgs/tools/networking/aircrack-ng/default.nix
> @@ -1,34 +1,101 @@
> [...]
> +
> +  meta = {
> +    description = "WiFi security auditing tools suite";
> +    homepage = "https://www.aircrack-ng.org/";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ caralice ];
> +    platforms = with lib.platforms; builtins.concatLists [ linux darwin cygwin netbsd openbsd freebsd illumos ];
> +    changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/ChangeLog";

missing `mainProgram`
