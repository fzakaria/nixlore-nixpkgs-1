From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: 11.5.5 -> 12.3.1
Date: Thu, 01 May 2025 15:58:59 +0000
Message-ID: <402709.rc2070448314@nixpkgs.nixlore.dev>
In-Reply-To: <402709.patch.441ea5a9f427@nixpkgs.nixlore.dev>
References: <402709@nixpkgs.nixlore.dev> <402709.patch.441ea5a9f427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402709#discussion_r2070448314
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
> @@ -53,7 +57,7 @@ buildDotnetModule rec {
>      install -Dm644 LoadByOS/LinuxConfigApp/libation_glass.svg $out/share/icons/hicolor/scalable/apps/libation.svg
>      install -Dm644 LoadByOS/LinuxConfigApp/Libation.desktop $out/share/applications/libation.desktop
>      substituteInPlace $out/share/applications/libation.desktop \
> -        --replace-fail "/usr/bin/libation" "${meta.mainProgram}"
> +      --replace-fail "/usr/bin/libation" "${meta.mainProgram}"

```suggestion
      --replace-fail "/usr/bin/libation" "libation"
```
just a further improvement.
