From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ciscoPacketTracer{7,8}: disown
Date: Wed, 18 Sep 2024 15:58:26 +0000
Message-ID: <342352.rc1765329595@nixpkgs.nixlore.dev>
In-Reply-To: <342352.patch.1c79bffa2911@nixpkgs.nixlore.dev>
References: <342352@nixpkgs.nixlore.dev> <342352.patch.1c79bffa2911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342352#discussion_r1765329595
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
> @@ -106,7 +106,7 @@ stdenvNoCC.mkDerivation (args: {
>      homepage = "https://www.netacad.com/courses/packet-tracer";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ lucasew ];
> +    maintainers = [];

```suggestion
    maintainers = with maintainers; [ ];
```
