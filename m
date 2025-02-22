From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typos in comments
Date: Sat, 22 Feb 2025 20:40:34 +0000
Message-ID: <384334.rc1966597152@nixpkgs.nixlore.dev>
In-Reply-To: <384334.patch.5aba99242eb2@nixpkgs.nixlore.dev>
References: <384334@nixpkgs.nixlore.dev> <384334.patch.5aba99242eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384334#discussion_r1966597152
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -16,7 +16,7 @@
>  if hash != null && sha256 != null then
>    throw "Only one of sha256 or hash can be set"
>  else
> -  # TODO: statically check if mercurial as the https support if the url starts woth https.
> +  # TODO: statically check if mercurial as the https support if the url starts worth https.

```suggestion
  # TODO: statically check if mercurial as the https support if the url starts with https.
```
