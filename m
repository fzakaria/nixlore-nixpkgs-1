From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 09:03:35 +0000
Message-ID: <382551.rc1988741288@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1988604644@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1988604644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1988741288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -105,7 +108,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "TUI framework for Python inspired by modern web development";
>      homepage = "https://github.com/Textualize/textual";
> -    changelog = "https://github.com/Textualize/textual/releases/tag/v${version}";
> +    changelog = "https://github.com/Textualize/textual/releases/tag/${src.tag}";

> I would still suggest going for `https://github.com/Textualize/textual/blob/${src.tag}/CHANGELOG.md` instead, because it offers a better overview.

Yes, it is preferable to use this indeed.
