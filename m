From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Thu, 04 Jul 2024 04:16:37 +0000
Message-ID: <303758.rc1665091675@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1665091675
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  postInstall = ''
> +    mkdir -p \
> +      $out/var/lib/gvm/gvmd/gvm-checking \
> +      $out/run/gvmd/gvmd.pid
> +  '';
> +
> +  meta = with lib; {
> +    description = "The central management service between security scanners and the user clients";

```suggestion
    description = "Central management service between security scanners and the user clients";
```

The policy has changed https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
