From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` failed to run in rescue USB `chroot` when `sudo` is not installed (used `doas` instead)
Date: Fri, 17 Nov 2023 20:05:52 +0000
Message-ID: <268134.c1817029941@nixpkgs.nixlore.dev>
In-Reply-To: <268134@nixpkgs.nixlore.dev>
References: <268134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268134#issuecomment-1817029941
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's ping the nixos-rebuild package maintainer @Profpatsch.

Is there a particular reason nixos-rebuild.sh only checks for `sudo` here?
