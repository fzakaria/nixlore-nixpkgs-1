From: "rdmark" <rdmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.1.2 -> 4.2.0
Date: Tue, 01 Apr 2025 06:03:43 +0000
Message-ID: <394933.rc2022196398@nixpkgs.nixlore.dev>
In-Reply-To: <394933.patch.5ecb2f292979@nixpkgs.nixlore.dev>
References: <394933@nixpkgs.nixlore.dev> <394933.patch.5ecb2f292979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394933#discussion_r2022196398
X-GitHub-Login: rdmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -24,17 +24,23 @@
>    dbus,
>    docbook-xsl-nons,
>    libxslt,

As mentioned elsewhere, remove these two and add cmark instead.
