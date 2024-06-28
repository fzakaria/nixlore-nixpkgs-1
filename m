From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Fri, 28 Jun 2024 23:26:24 +0000
Message-ID: <319818.rc1659403232@nixpkgs.nixlore.dev>
In-Reply-To: <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1659403232
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rm $out/bin/install-clever-completion
> +    rm $out/bin/uninstall-clever-completion
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/CleverCloud/clever-tools";
> +    changelog = "https://github.com/CleverCloud/clever-tools/blob/${version}/CHANGELOG.md";
> +    description = "Deploy on Clever Cloud and control you applications, add-ons, services from command line";

```suggestion
    description = "Deploy on Clever Cloud and control your applications, add-ons, services from command line";
```
