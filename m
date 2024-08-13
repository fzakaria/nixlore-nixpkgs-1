From: "Gordon-BP" <Gordon-BP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Updating azure-cli extensions and extension version numbers
Date: Tue, 13 Aug 2024 15:30:25 +0000
Message-ID: <334410.rc1715509701@nixpkgs.nixlore.dev>
In-Reply-To: <334410.rc1715492747@nixpkgs.nixlore.dev>
References: <334410@nixpkgs.nixlore.dev> <334410.rc1715492747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334410#discussion_r1715509701
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/extensions-generated.nix b/pkgs/tools/admin/azure-cli/extensions-generated.nix
> @@ -839,6 +839,13 @@
>      sha256 = "ab19142c9a2e06190b6dac272d8cf29e179c9e283f965f8e3a4d29275b847ce5";
>      description = "Microsoft Azure Command-Line Tools SiteRecovery Extension";
>    };
> +  ssh = mkAzExtension rec {
> +    pname = "ssh";
> +    version = "1.1.3";

Hey good question! I think it is a typo. I checked the release notes page and the latest version is 2.63.0

https://learn.microsoft.com/en-us/cli/azure/release-notes-azure-cli

I'll go ahead and re-run the script with that version, thanks for the catch!
