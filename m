From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znapzend: 0.21.0 -> 0.23.2
Date: Fri, 30 Aug 2024 04:10:41 +0000
Message-ID: <326606.rc1737884807@nixpkgs.nixlore.dev>
In-Reply-To: <326606.patch.c59ec5c27a69@nixpkgs.nixlore.dev>
References: <326606@nixpkgs.nixlore.dev> <326606.patch.c59ec5c27a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326606#discussion_r1737884807
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -1,68 +1,65 @@
> [...]
> +  installCheckPhase = ''
> +    $out/bin/znapzend --version
>    '';
>  
>    meta = with lib; {
>      description = "High performance open source ZFS backup with mbuffer and ssh support";
>      homepage    = "https://www.znapzend.org";
>      license     = licenses.gpl3;

```suggestion
  meta = {
    description = "High performance open source ZFS backup with mbuffer and ssh support";
    homepage    = "https://www.znapzend.org";
    license     = lib.licenses.gpl3;
```
