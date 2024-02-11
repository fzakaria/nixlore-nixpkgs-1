From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: allow specifying multiple databases in ensureDBOwnership
Date: Sun, 11 Feb 2024 21:14:22 +0000
Message-ID: <287788.rc1485665801@nixpkgs.nixlore.dev>
In-Reply-To: <287788.patch.59aabe88c77b@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev> <287788.patch.59aabe88c77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788#discussion_r1485665801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -345,3 +345,5 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - QtMultimedia has changed its default backend to `QT_MEDIA_BACKEND=ffmpeg` (previously `gstreamer` on Linux or `darwin` on MacOS).
>    The previous native backends remain available but are now minimally maintained. Refer to [upstream documentation](https://doc.qt.io/qt-6/qtmultimedia-index.html#ffmpeg-as-the-default-backend) for further details about each platform.
>  
> +- `services.postgresql.ensureUsers.*.ensureDBOwnership` now accepts a list of database names of which to set the owner besides setting it to `true` to set the owner of the database with the same name as the owner.

Please sort this somewhere into the list like mentioned in the comment above the next headline.
