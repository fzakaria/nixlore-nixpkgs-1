From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Wed, 26 Jun 2024 18:36:51 +0000
Message-ID: <322625.rc1655357650@nixpkgs.nixlore.dev>
In-Reply-To: <322625.r2142682438@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.r2142682438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1655357650
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -374,10 +374,10 @@ let
>        sha256 =
>          (
>            if cudaSupport then
> -            { x86_64-linux = "sha256-vUoAPkYKEnHkV4fw6BI0mCeuP2e8BMCJnVuZMm9LwSA="; }
> +            { x86_64-linux = "sha256-vAF5JwpINIp4pn1tFFl5059m/8/hn2cmEia04h9hHAw="; }

Hash update without a version change?
