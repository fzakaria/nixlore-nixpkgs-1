From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Wed, 28 Aug 2024 05:28:53 +0000
Message-ID: <337855.rc1734012937@nixpkgs.nixlore.dev>
In-Reply-To: <337855.patch.342fb8a152c0@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev> <337855.patch.342fb8a152c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#discussion_r1734012937
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
> @@ -50,10 +50,16 @@ rec {
> [...]
> +  # due to severe breaking changes, the bump can wait a little bit to
> +  # give the most proactive users time to migrate, but don’t hold off
> +  # for too long.
> +  #
> +  # Packages which depend on FFmpeg should generally use these
> +  # unversioned aliases to allow for quicker migration to new releases,
> +  # but can pin one of the versioned variants if they do not work with
> +  # the current default version.

ACK.
