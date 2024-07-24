From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Wed, 24 Jul 2024 15:37:40 +0000
Message-ID: <328669.rc1690036022@nixpkgs.nixlore.dev>
In-Reply-To: <328669.patch.3b04bffbd541@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.patch.3b04bffbd541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1690036022
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    tests = {
> +      inherit (nixosTests) dependency-track;
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Dependency-Track is an intelligent Component Analysis platform that allows organizations to identify and reduce risk in the software supply chain";

```suggestion
    description = "Intelligent Component Analysis platform that allows organizations to identify and reduce risk in the software supply chain";
```
