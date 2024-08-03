From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Sat, 03 Aug 2024 07:11:55 +0000
Message-ID: <331862.rc1702572258@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1702391458@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1702391458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702572258
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "GitKraken CLI is the ultimate CLI for Git collaboration";
> +    homepage = "https://www.gitkraken.com";
> +    license = lib.licenses.unfree;
> +    maintainers = [ lib.maintainers.pinage404 ];
> +    mainProgram = "gk";
> +    platforms = [ "x86_64-linux" ];

My preference is to add them to this PR, see comment on `src` above.
I also recommend to squash all commits into a single one prior final review, makes it a bit easier on the package and git history 🙂
