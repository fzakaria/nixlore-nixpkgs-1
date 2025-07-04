From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarr: init at 1.6.1
Date: Fri, 04 Jul 2025 03:34:14 +0000
Message-ID: <402558.rc2184239677@nixpkgs.nixlore.dev>
In-Reply-To: <402558.patch.4f396027ef43@nixpkgs.nixlore.dev>
References: <402558@nixpkgs.nixlore.dev> <402558.patch.4f396027ef43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402558#discussion_r2184239677
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amarr/package.nix b/pkgs/by-name/am/amarr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/amarr \
> +      --set JAVA_HOME ${jre} \
> +  '';
> +
> +  meta = {
> +    description = "aMule Torrent connector for Servarr";
> +    homepage = "https://github.com/vexdev/amarr";

add changelog

```suggestion
    homepage = "https://github.com/vexdev/amarr";
    changelog = "https://github.com/vexdev/amarr/releases/tag/${finalAttrs.src.tag}";
```
