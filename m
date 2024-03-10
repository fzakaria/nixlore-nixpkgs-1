From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Sun, 10 Mar 2024 17:02:17 +0000
Message-ID: <286360.rc1518897727@nixpkgs.nixlore.dev>
In-Reply-To: <286360.patch.09b82b349a12@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev> <286360.patch.09b82b349a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#discussion_r1518897727
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -136,6 +138,7 @@ let
>        fi
>      done
>  
> +    # lopp through the entries of /etc in the fhs environment.

```suggestion
    # loop through the entries of /etc in the fhs environment.
```
Somehow this got un-fixed after we discussed it previously.
