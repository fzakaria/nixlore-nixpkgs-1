From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Wed, 25 Jun 2025 14:26:03 +0000
Message-ID: <419421.rc2166867673@nixpkgs.nixlore.dev>
In-Reply-To: <419421.rc2165071587@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev> <419421.rc2165071587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#discussion_r2166867673
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "A portable version of LEGO Island (Version 1.1, English) based on the isle decompilation project.";
> +    homepage = "https://github.com/isledecomp/isle-portable";
> +    license = lib.licenses.unfree;

I am unsure how they figure they are allowed to distribute under those licenses as this is not a clean room reproduction, it is very obviously a derivative project since the entire point of the Isle project is to compare assembly output to match the original. Then the portable project is based upon the decompilation. So I do not see how they have the rights to distribute under those terms.
