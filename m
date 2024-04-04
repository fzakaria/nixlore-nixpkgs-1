From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fspy: mark insecure due to vendoring ancient Electron
Date: Thu, 04 Apr 2024 03:03:58 +0000
Message-ID: <301400.rc1550825835@nixpkgs.nixlore.dev>
In-Reply-To: <301400.patch.533c81beee5c@nixpkgs.nixlore.dev>
References: <301400@nixpkgs.nixlore.dev> <301400.patch.533c81beee5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301400#discussion_r1550825835
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fspy/default.nix b/pkgs/applications/misc/fspy/default.nix
> @@ -19,6 +19,7 @@ in appimageTools.wrapType2 {
>      description = "A cross platform app for quick and easy still image camera matching";
>      license = licenses.gpl3;
>      homepage = "https://fspy.io/";
> +    knownVulnerabilities = [ "Vendors ancient Electron" ];

```suggestion
    knownVulnerabilities = [ "Vendors Electron 8 (end-of-life)" ];
```
to give some clarity
