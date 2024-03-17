From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: Add friedrichaltheide to maintainers
Date: Sun, 17 Mar 2024 09:51:47 +0000
Message-ID: <296595.rc1527459938@nixpkgs.nixlore.dev>
In-Reply-To: <296595.patch.b7386abb63c8@nixpkgs.nixlore.dev>
References: <296595@nixpkgs.nixlore.dev> <296595.patch.b7386abb63c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296595#discussion_r1527459938
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -146,7 +146,7 @@ in stdenv.mkDerivation rec {
>      '';
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = "GPL";
> -    maintainers = [ lib.maintainers.sander ];
> +    maintainers = [ lib.maintainers.sander friedrichaltheide ];

```suggestion
    maintainers = [ lib.maintainers.sander lib.maintainers.friedrichaltheide ];
```
