From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 12:42:00 +0000
Message-ID: <382440.rc1957317238@nixpkgs.nixlore.dev>
In-Reply-To: <382440.patch.ad53a8451f80@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev> <382440.patch.ad53a8451f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#discussion_r1957317238
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/ui.nix b/pkgs/by-name/in/incus/ui.nix
> @@ -12,32 +12,28 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "incus-ui";
> -  version = "0.7";
> +  version = "incus-0.14.6";

```suggestion
  version = "0.14.6";
```
