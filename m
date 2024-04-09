From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc1541: init at 4.1
Date: Tue, 09 Apr 2024 11:22:27 +0000
Message-ID: <291473.rc1557472920@nixpkgs.nixlore.dev>
In-Reply-To: <291473.patch.a38bfa7f826a@nixpkgs.nixlore.dev>
References: <291473@nixpkgs.nixlore.dev> <291473.patch.a38bfa7f826a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291473#discussion_r1557472920
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preCheck
> +    make test
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "tool for creating Commodore 1541 Floppy disk images in D64, D71 or D81 format";

```suggestion
    description = "Tool for creating Commodore 1541 Floppy disk images in D64, D71 or D81 format";
```
