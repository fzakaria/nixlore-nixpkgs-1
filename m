From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-markdownextradata-plugin: init at 0.2.4
Date: Mon, 18 Dec 2023 09:36:09 +0000
Message-ID: <271193.rc1429788163@nixpkgs.nixlore.dev>
In-Reply-To: <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
References: <271193@nixpkgs.nixlore.dev> <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271193#discussion_r1429788163
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6933,12 +6933,13 @@ self: super: with self; {
> [...]
>    mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
>    mkdocs-exclude = callPackage ../development/python-modules/mkdocs-exclude { };
> -  mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };
> -  mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
>    mkdocs-git-authors-plugin = callPackage ../development/python-modules/mkdocs-git-authors-plugin { };
> +  mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
>    mkdocs-git-revision-date-localized-plugin = callPackage ../development/python-modules/mkdocs-git-revision-date-localized-plugin { };
> +  mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };

Why are these lines changed?
