From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sun, 16 Mar 2025 04:38:35 +0000
Message-ID: <388201.rc1997480079@nixpkgs.nixlore.dev>
In-Reply-To: <388201.patch.914349126505@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev> <388201.patch.914349126505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#discussion_r1997480079
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -1,31 +1,53 @@
> [...]
>    version = "1.280.0";
>  
> -  src = fetchurl {
> -    url = "https://registry.npmjs.org/@github/copilot-language-server/-/copilot-language-server-${version}.tgz";
> -    hash = "sha256-6UniNoKUoATY+7amMoyWmo0DxEM82Iuu2Jf8P2raWx4=";
> +  src = fetchzip {
> +    url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-native-${finalAttrs.version}.zip";
> +    hash = "sha256-tygL6bXYRtcBI0iEO02HXHflp7XX3l9s+0Z1XRoMqms=";

```suggestion
    hash = "sha256-s47WaWH0ov/UazQCOFBUAO6ZYgCmCpQ1o79KjAVJFh4=";
```
