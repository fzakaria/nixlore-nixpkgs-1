From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aegisub: 3.3.3 -> feature_11
Date: Fri, 05 Apr 2024 03:55:37 +0000
Message-ID: <301606.rc1552806284@nixpkgs.nixlore.dev>
In-Reply-To: <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev> <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606#discussion_r1552806284
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -2,162 +2,214 @@
> [...]
> -  inherit (darwin.apple_sdk.frameworks) CoreText CoreFoundation AppKit Carbon IOKit Cocoa;
> +
> +  full_version = "feature_11";
> +
> +  bestsource = fetchFromGitHub {
> +    owner = "vapoursynth";
> +    repo = "bestsource";
> +    rev = "ba1249c1f5443be6d0ec2be32490af5bbc96bf99";

Please provide links to find these revisions, for example

```suggestion
    # https://github.com/arch1t3cht/Aegisub/blob/feature_11/subprojects/bestsource.wrap#L3
    rev = "ba1249c1f5443be6d0ec2be32490af5bbc96bf99";
```
