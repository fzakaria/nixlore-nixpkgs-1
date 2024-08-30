From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znapzend: 0.21.0 -> 0.23.2
Date: Fri, 30 Aug 2024 05:02:32 +0000
Message-ID: <326606.rc1737933713@nixpkgs.nixlore.dev>
In-Reply-To: <326606.rc1737883802@nixpkgs.nixlore.dev>
References: <326606@nixpkgs.nixlore.dev> <326606.rc1737883802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326606#discussion_r1737933713
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -1,68 +1,65 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "oetiker";
>      repo = "znapzend";
> -    rev = "v${version}";
> -    inherit sha256;
> +    # Sometimes there's a branch with the same name as the tag,
> +    # confusing fetchFromGitHub. Working around this by prefixing
> +    # with `refs/tags/`.

No.
This was annoying to find out and I'll leave it as-is to not run into this again when I touch it next time.
