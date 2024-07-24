From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmp: init at 1.1.1
Date: Wed, 24 Jul 2024 11:15:11 +0000
Message-ID: <329351.rc1689591151@nixpkgs.nixlore.dev>
In-Reply-To: <329351.r2196368813@nixpkgs.nixlore.dev>
References: <329351@nixpkgs.nixlore.dev> <329351.r2196368813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329351#discussion_r1689591151
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmp/default.nix b/pkgs/by-name/cb/cbmp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI App for converting cursor svg file to png";
> +    homepage = "https://github.com/ful1e5/cbmp";
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
