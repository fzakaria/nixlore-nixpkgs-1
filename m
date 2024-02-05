From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Mon, 05 Feb 2024 17:24:21 +0000
Message-ID: <285657.rc1478612391@nixpkgs.nixlore.dev>
In-Reply-To: <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev> <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#discussion_r1478612391
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 ./bin/* -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Aliza MS DICOM Viewer";

```suggestion
    description = "A DICOM Viewer";
```

Do not be self-referent on description (except in cases of inside-jokes like  "GNU's Not Unix").
