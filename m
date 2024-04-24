From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Wed, 24 Apr 2024 10:42:02 +0000
Message-ID: <305096.rc1577678426@nixpkgs.nixlore.dev>
In-Reply-To: <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1577678426
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    installManPage $out/*.1
> +    rm -rf $out/*.1
> +  '';
> +
> +  dontInstall = true;
> +
> +  meta = with lib; {
> +    description = "Two very simple scripts for converting xml to groff or html.";

```suggestion
    description = "Two very simple scripts for converting xml to groff or html";
```
