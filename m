From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Tue, 17 Dec 2024 03:08:23 +0000
Message-ID: <365416.rc1887835361@nixpkgs.nixlore.dev>
In-Reply-To: <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1887835361
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recon-ng/package.nix b/pkgs/by-name/re/recon-ng/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  postInstall = ''
> +    cp VERSION $out/${python3.sitePackages}/
> +    cp -R recon/core/web/{definitions.yaml,static,templates} $out/${python3.sitePackages}/recon/core/web/
> +  '';
> +
> +  meta = {
> +    description = "A full-featured reconnaissance framework designed with the goal of providing a powerful environment to conduct open source web-based reconnaissance quickly and thoroughly.";

```suggestion
    description = "Full-featured framework providing a powerful environment to conduct web-based reconnaissance";
```

too long
