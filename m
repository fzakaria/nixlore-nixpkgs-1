From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.17.2 -> 4.18.5
Date: Sun, 03 Nov 2024 20:31:16 +0000
Message-ID: <338208.rc1827060782@nixpkgs.nixlore.dev>
In-Reply-To: <338208.patch.42b98e84927e@nixpkgs.nixlore.dev>
References: <338208@nixpkgs.nixlore.dev> <338208.patch.42b98e84927e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338208#discussion_r1827060782
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -54,14 +54,14 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "Mudlet";
>      repo = "Mudlet";
>      rev = "Mudlet-${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
> +    hash = "sha256-/MsL3iV9dYCRuplUA6NQv6/lTbi6My8k9HWx4L0bnUA=";
>    };

You need to remove the patch added here on master.
