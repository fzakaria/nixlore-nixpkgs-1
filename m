From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get-graphql-schema: remove usage of mkYarnPackage
Date: Sat, 03 Aug 2024 09:37:30 +0000
Message-ID: <331912.rc1702655666@nixpkgs.nixlore.dev>
In-Reply-To: <331912.patch.b812646b7977@nixpkgs.nixlore.dev>
References: <331912@nixpkgs.nixlore.dev> <331912.patch.b812646b7977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331912#discussion_r1702655666
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/get-graphql-schema/package.nix b/pkgs/by-name/ge/get-graphql-schema/package.nix
> @@ -15,23 +19,18 @@
> [...]
> -  postFixup = ''
> -    substituteInPlace $out/libexec/get-graphql-schema/deps/get-graphql-schema/dist/index.js \
> -      --replace-fail "#!/usr/bin/env node" "#!${lib.getExe nodejs_22}"
> -    chmod +x $out/bin/get-graphql-schema
> -  '';
>    meta = {
>      description = "Command line tool for generating a changelog from git tags and commit history";
>      homepage = "https://github.com/cookpete/auto-changelog";

Drive-by comment: These seem to be the wrong meta attribute values for this package?
