From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seclists: add archiveExtract option
Date: Thu, 15 Aug 2024 14:55:14 +0000
Message-ID: <329917.rc1718523124@nixpkgs.nixlore.dev>
In-Reply-To: <329917.patch.34e70823e1fd@nixpkgs.nixlore.dev>
References: <329917@nixpkgs.nixlore.dev> <329917.patch.34e70823e1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329917#discussion_r1718523124
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
> @@ -1,34 +1,75 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "Collection of multiple types of lists used during security assessments, collected in one place";
> +      homepage = "https://github.com/danielmiessler/seclists";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [

```suggestion
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [
```
