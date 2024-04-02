From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runpodctl: init at 1.14.4
Date: Tue, 02 Apr 2024 00:40:44 +0000
Message-ID: <300790.rc1547004863@nixpkgs.nixlore.dev>
In-Reply-To: <300790.patch.daa4e17814bb@nixpkgs.nixlore.dev>
References: <300790@nixpkgs.nixlore.dev> <300790.patch.daa4e17814bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300790#discussion_r1547004863
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runpodctl/package.nix b/pkgs/by-name/ru/runpodctl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postInstall = ''
> +    rm $out/bin/docs # remove the docs binary
> +    mv $out/bin/cli $out/bin/runpodctl
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/runpod/runpodctl/";
> +    description = "CLI tool to automate / manage GPU pods for runpod.io.";

```suggestion
    description = "CLI tool to automate / manage GPU pods for runpod.io";
```
