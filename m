From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] azure-cli: remove unnecessary pins
Date: Sun, 14 Jul 2024 16:00:03 +0000
Message-ID: <326840.rc1677161536@nixpkgs.nixlore.dev>
In-Reply-To: <326840.patch.db09ceb5bbdc@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev> <326840.patch.db09ceb5bbdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840#discussion_r1677161536
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
> @@ -6,6 +6,13 @@
>  #   ./query-extension-index.sh --requirements=false --download --nix --cli-version=<version>
>  { mkAzExtension }:
>  {
> +  acat = mkAzExtension rec {

Please commit each extension init/update in a separate commit, following the commit naming conventions. Prefix for commits should be `azure-cli-extensions.<extension-name>` as this is how extensions are exposed externally (for example in the search).
