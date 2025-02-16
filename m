From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 12:41:44 +0000
Message-ID: <382440.rc1957317175@nixpkgs.nixlore.dev>
In-Reply-To: <382440.patch.ad53a8451f80@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev> <382440.patch.ad53a8451f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#discussion_r1957317175
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/ui.nix b/pkgs/by-name/in/incus/ui.nix
> @@ -12,32 +12,28 @@
> [...]
> +  version = "incus-0.14.6";
>  
>    src = fetchFromGitHub {
> -    owner = "canonical";
> -    repo = "lxd-ui";
> +    owner = "zabbly";
> +    repo = "incus-ui-canonical";
>      rev = "refs/tags/${version}";

```suggestion
    tag = "incus-${version}";
```
