From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Builds abcde with patches for single track CDs and genre 255 issues
Date: Wed, 11 Dec 2024 21:34:53 +0000
Message-ID: <278150.rc1881033960@nixpkgs.nixlore.dev>
In-Reply-To: <278150.patch.738102e96204@nixpkgs.nixlore.dev>
References: <278150@nixpkgs.nixlore.dev> <278150.patch.738102e96204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278150#discussion_r1881033960
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/abcde/default.nix b/pkgs/applications/audio/abcde/default.nix
> @@ -1,16 +1,23 @@
> [...]
>      inherit version;
> -    src = fetchurl {
> -      url = "https://abcde.einval.com/download/abcde-${version}.tar.gz";
> -      sha256 = "091ip2iwb6b67bhjsj05l0sxyq2whqjycbzqpkfbpm4dlyxx0v04";
> +    #src = fetchurl {
> +    #  url = "https://abcde.einval.com/download/abcde-${version}.tar.gz";
> +    #  sha256 = "091ip2iwb6b67bhjsj05l0sxyq2whqjycbzqpkfbpm4dlyxx0v04";
> +    #};

```suggestion
```
No need to keep this around, we have the git history.
Please also squash all commits, and reword your commit to follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
I'll merge the PR soon after.
