From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 19:54:11 +0000
Message-ID: <299618.rc1545487882@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.87b3dc5b462b@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.87b3dc5b462b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1545487882
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
> @@ -0,0 +1,65 @@
> [...]
> +## `buildDubPackage` parameters {#builddubpackage-parameters}
> +
> +The `buildDubPackage` function takes an attrset of parameters that are passed on to `stdenv.mkDerivation`.
> +
> +The following parameters are specific to `buildDubPackage`:
> +
> +* `dubLock`: The `dub` lockfile. Can be either a path to the file, or an attrset already parsed with `lib.importJSON`.
> +  This is useful if you want to use `dub` dependencies not already in the lockfile.

I think an example and an explanation of why this could happen could be useful.
