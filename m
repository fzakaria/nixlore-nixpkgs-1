From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 05:11:09 +0000
Message-ID: <356497.rc1845292262@nixpkgs.nixlore.dev>
In-Reply-To: <356497.rc1845281490@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.rc1845281490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845292262
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscaler/package.nix b/pkgs/by-name/up/upscaler/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = {
> +    description = "Upscale and enhance images";
> +    homepage = "https://tesk.page/upscaler";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ grimmauld ];

(add me as well)
