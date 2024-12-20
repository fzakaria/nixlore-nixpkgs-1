From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-bin: 131.0.2-1 -> 133.0.3-1
Date: Fri, 20 Dec 2024 15:55:05 +0000
Message-ID: <366839.rc1894104266@nixpkgs.nixlore.dev>
In-Reply-To: <366839.patch.abe985ccc9bd@nixpkgs.nixlore.dev>
References: <366839@nixpkgs.nixlore.dev> <366839.patch.abe985ccc9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366839#discussion_r1894104266
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
> @@ -27,7 +27,7 @@ appimageTools.wrapType2 {
>      description = "Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
>      homepage = "https://librewolf.net";
>      license = lib.licenses.mpl20;
> -    maintainers = with lib.maintainers; [ ];
> +    maintainers = with lib.maintainers; [ dwrege ];

Thank you for picking this up @DominicWrege. Since you're adding yourself to this package's maintainers and not the nixpkgs maintainter-list ,I think the subject for this commit should be changed to make things more clear and avoid confusion. For example:

```diff
librewolf-bin: add dwrege as maintainer
```
