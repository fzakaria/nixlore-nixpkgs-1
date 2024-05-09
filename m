From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 05:37:18 +0000
Message-ID: <310156.rc1594987472@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1594986000@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1594986000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594987472
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.halo.run";
> +    description = "Self-hosted dynamic blogging program";
> +    maintainers = with lib.maintainers; [ yah ];
> +    license = lib.licenses.gpl3Only;
> +    platforms = [ "aarch64-linux" "x86_64-linux" ];
> +    mainProgram = "halo";

Thank you 🙏, I will change it immediately.
