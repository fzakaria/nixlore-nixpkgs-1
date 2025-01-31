From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaci: init at 0-unstable-2024-12-10
Date: Fri, 31 Jan 2025 11:45:03 +0000
Message-ID: <276142.rc1937101086@nixpkgs.nixlore.dev>
In-Reply-To: <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
References: <276142@nixpkgs.nixlore.dev> <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276142#discussion_r1937101086
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaci/package.nix b/pkgs/by-name/fl/flaci/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --add-flags "--no-sandbox"
> +
> +    runHook postInstall
> +  '';
> +
> +  dontWrapGApps = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
