From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Sat, 08 Feb 2025 18:58:24 +0000
Message-ID: <373930.rc1947929461@nixpkgs.nixlore.dev>
In-Reply-To: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1947929461
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/qoomon/git-conventional-commits";
> +    description = "Generate semantic version, markdown changelogs, and validate commit messages";

Nit: This isn't grammatically correct. Any ideas for a better description?
