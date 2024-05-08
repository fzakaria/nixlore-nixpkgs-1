From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.modernx-zydezu: 0.2.9 -> 0.3.4
Date: Wed, 08 May 2024 21:30:54 +0000
Message-ID: <310064.rc1594714681@nixpkgs.nixlore.dev>
In-Reply-To: <310064.patch.500fb7e7a9e1@nixpkgs.nixlore.dev>
References: <310064@nixpkgs.nixlore.dev> <310064.patch.500fb7e7a9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310064#discussion_r1594714681
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix b/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix
> @@ -7,14 +7,14 @@
> [...]
>  
>    scriptPath = "modernx.lua";
>    src = fetchFromGitHub {
>      owner = "zydezu";
>      repo = "ModernX";
>      rev = finalAttrs.version;
> -    hash = "sha256-Tq/v8EbojvOSSwbu8kdbLVxZWZNi1UH6zAPTcsUcgog";
> +    hash = "sha256-iFIkYdTWxKO/UnN187p12/VeKHcGdPw5IN5sr7n1vHo=";

```suggestion
    hash = "sha256-RMvIh2cJrwAuWB+uOZ/JkEHyn7PjimlUZPeUb1+C118=";
```
hash mismatch on aarch64-linux. this tag might have been force pushed
