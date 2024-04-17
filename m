From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: replace source urls for apache dependencies with stable ones
Date: Wed, 17 Apr 2024 19:41:38 +0000
Message-ID: <304845.rc1569415457@nixpkgs.nixlore.dev>
In-Reply-To: <304845.patch.861d189a3c45@nixpkgs.nixlore.dev>
References: <304845@nixpkgs.nixlore.dev> <304845.patch.861d189a3c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304845#discussion_r1569415457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -75,12 +75,12 @@ let
> [...]
> -    url = "https://dlcdn.apache.org//commons/lang/binaries/commons-lang3-3.14.0-bin.zip";
> +    url = "https://archive.apache.org/dist/commons/lang/binaries/commons-lang3-3.14.0-bin.zip";
>      sha512 = "sha512-eKF1IQ6PDtifb4pMHWQ2SYHIh0HbMi3qpc92lfbOo3uSsFJVR3n7JD0AdzrG17tLJQA4z5PGDhwyYw0rLeLsXw==";
>    };
>  
>    apache_commons_text = fetchzip {
> -    url = "https://dlcdn.apache.org//commons/text/binaries/commons-text-1.11.0-bin.zip";
> +    url = "https://archive.apache.org/dist/commons/text/binaries/commons-text-1.11.0-bin.zip";

```suggestion
    url = "mirror://apache/commons/text/binaries/commons-text-1.11.0-bin.zip";
```
