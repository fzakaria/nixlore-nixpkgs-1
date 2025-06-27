From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 15:24:30 +0000
Message-ID: <418507.rc2172281245@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172281245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Open source mod manager for the video game RimWorld";
> +    homepage = "https://github.com/RimSort/RimSort";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      (

```suggestion
      # for copied libsteam_api.so
      (
```
