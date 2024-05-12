From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: unstable-2023-10-06 -> unstable-2024-05-12
Date: Sun, 12 May 2024 16:24:19 +0000
Message-ID: <311087.rc1597670991@nixpkgs.nixlore.dev>
In-Reply-To: <311087.patch.c8e99f0d10b6@nixpkgs.nixlore.dev>
References: <311087@nixpkgs.nixlore.dev> <311087.patch.c8e99f0d10b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311087#discussion_r1597670991
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -2,18 +2,19 @@
> [...]
>    pname = "sherlock";
> -  version = "unstable-2023-10-06";
> +  version = "unstable-2024-05-12";
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "sherlock-project";
>      repo = pname;

```suggestion
    repo = "sherlock";
```
Being explicit is better here. Else if for some reason, pname changes, it'll break the whole derivation.
