From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachimarupop: init at 2022.07.12
Date: Sun, 19 Nov 2023 17:06:57 +0000
Message-ID: <267767.rc1398458698@nixpkgs.nixlore.dev>
In-Reply-To: <267767.rc1398213405@nixpkgs.nixlore.dev>
References: <267767@nixpkgs.nixlore.dev> <267767.rc1398213405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267767#discussion_r1398458698
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hachimarupop/package.nix b/pkgs/by-name/ha/hachimarupop/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/noriokanisawa/HachiMaruPop";
> +    description = "A cute, Japanese font";
> +    license = lib.licenses.ofl;
> +    maintainers = with lib.maintainers; [ AndersonTorres ];

No problem, that makes it clear. Checking it thoroughly, someone packaged it and got merged before yours (https://github.com/NixOS/nixpkgs/pull/267922).
