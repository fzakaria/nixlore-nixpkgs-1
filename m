From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synadm: 0.47 -> 0.48
Date: Tue, 13 May 2025 15:48:07 +0000
Message-ID: <405370.rc2087148416@nixpkgs.nixlore.dev>
In-Reply-To: <405370.patch.a5d2bfd1ff76@nixpkgs.nixlore.dev>
References: <405370@nixpkgs.nixlore.dev> <405370.patch.a5d2bfd1ff76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405370#discussion_r2087148416
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synadm/package.nix b/pkgs/by-name/sy/synadm/package.nix
> @@ -41,8 +46,9 @@ python3.pkgs.buildPythonApplication rec {
>        conveniently issue commands available via its admin API's
>        (element-hq/synapse@master/docs/admin_api)
>      '';
> -    changelog = "https://github.com/JOJ0/synadm/releases/tag/v${version}";
> -    homepage = "https://github.com/JOJ0/synadm";
> +    changelog = "https://codeberg.org/synadm/synadm/releases/tag/${src.tag}";
> +    downloadUrl = "https://codeberg.org/synadm/synadm";

```suggestion
    downloadPage = "https://codeberg.org/synadm/synadm";
```
