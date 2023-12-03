From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission_4-{qt,gtk}: fix darwin build, install darwin application bundle
Date: Sun, 03 Dec 2023 01:54:30 +0000
Message-ID: <271650.r1760999238@nixpkgs.nixlore.dev>
In-Reply-To: <271650@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650#pullrequestreview-1760999238
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i noticed there were some pkg-conf warnings at the start of the build for gtk.

following them through seems like adding 
pcre2, libdatrie, libthai, libepoxy, and xorg.libXdmcp to the build inputs when gtk3 is enabled satisfied all of them. though that didn't seem to help with the greyed out menu items.
