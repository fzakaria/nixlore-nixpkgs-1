From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc71_laptop: rectify meta.platforms
Date: Tue, 20 May 2025 15:38:41 +0000
Message-ID: <409101.rc2098299007@nixpkgs.nixlore.dev>
In-Reply-To: <409101.patch.645719c0b32b@nixpkgs.nixlore.dev>
References: <409101@nixpkgs.nixlore.dev> <409101.patch.645719c0b32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409101#discussion_r2098299007
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qc71_laptop/default.nix b/pkgs/os-specific/linux/qc71_laptop/default.nix
> @@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/pobrn/qc71_laptop/";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ aacebedo ];
> -    platforms = platforms.linux;
> +    platforms = platforms.x86_64-linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
