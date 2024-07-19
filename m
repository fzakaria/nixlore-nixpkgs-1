From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:17:49 +0000
Message-ID: <328519.rc1684984663@nixpkgs.nixlore.dev>
In-Reply-To: <328519.patch.214032e12172@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.patch.214032e12172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1684984663
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +        --set GOROOT ${goEncore}/share/go
> +    '';
> +
> +  vendorHash = "sha256-lM03+eBrny7uNKAq4xuQ3HSmX+aglaSEaRCetGgdyjQ=";
> +  proxyVendor = true;
> +
> +  meta = with lib; {
> +    description = "Encore is the Backend Development Platform purpose-built to help you create event-driven and distributed systems.";

The following suggestions follows recommendations for meta.description as outlined in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
```suggestion
    description = "Backend Development Platform to create event-driven and distributed systems";
```
