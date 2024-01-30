From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 19:37:13 +0000
Message-ID: <268559.rc1471843277@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1470910071@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1470910071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1471843277
X-GitHub-Login: nikstur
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

I think this is good enough for now. No reason to block the PR over this.
