From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbforwarder: init at 1.4.0
Date: Thu, 17 Apr 2025 04:46:43 +0000
Message-ID: <396783.rc2048222853@nixpkgs.nixlore.dev>
In-Reply-To: <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
References: <396783@nixpkgs.nixlore.dev> <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396783#discussion_r2048222853
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbforwarder/package.nix b/pkgs/by-name/ad/adbforwarder/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "ADB Forwarder for ALVR (Air Light VR)";
> +    longDescription = ''
> +      ADB Forwarder is a tool for ALVR that handles ADB connections to Android
> +      VR headsets.
> +    '';

```suggestion
    description = "Handle ADB connections to Android VR headsets for ALVR";
```
