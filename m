From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 16:51:49 +0000
Message-ID: <268559.rc1471604130@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1470910071@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1470910071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1471604130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -17,7 +17,7 @@ let
>    src = tuxedo-rs.src;
>    sourceRoot = "source/tailor_gui";
>    pname = "tailor_gui";
> -  version = tuxedo-rs.version;
> +  version = "0.2.3";

tuxedo-rs could be updated and also include an update to tuxedo-gui but we could forget to update the version number here.

Could we just download the subdirectory or do we need all? If we just need the subdirs we could just fetch them for eac package.
