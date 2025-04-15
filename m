From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aapt, apksigner: add NixOS/android to maintainers
Date: Tue, 15 Apr 2025 10:56:54 +0000
Message-ID: <398810.rc2044254340@nixpkgs.nixlore.dev>
In-Reply-To: <398810.patch.8a2631f0c924@nixpkgs.nixlore.dev>
References: <398810@nixpkgs.nixlore.dev> <398810.patch.8a2631f0c924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398810#discussion_r2044254340
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aapt/package.nix b/pkgs/by-name/aa/aapt/package.nix
> @@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation rec {
>      mainProgram = "aapt2";
>      homepage = "https://developer.android.com/tools/aapt2";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ linsui ];
> +    maintainers = with lib.maintainers; [ linsui ] ++ teams.android.members;

```suggestion
    maintainers = with lib.maintainers; [ linsui ] ++ lib.teams.android.members;
```
