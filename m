From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Mon, 10 Feb 2025 14:28:00 +0000
Message-ID: <380265.rc1949163185@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1949163185
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -244,12 +242,12 @@ flutter319.buildFlutterApplication rec {
>      })
>    ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
>      homepage = "https://rustdesk.com";

```suggestion
    homepage = "https://rustdesk.com";
    changelog = "https://github.com/rustdesk/rustdesk/releases/${version}";
```
