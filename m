From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: crun: kernel 6.1.59 breaks compatibility with crun < 1.9.2
Date: Tue, 14 Nov 2023 08:19:38 +0000
Message-ID: <266302.c1809730383@nixpkgs.nixlore.dev>
In-Reply-To: <266302@nixpkgs.nixlore.dev>
References: <266302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266302#issuecomment-1809730383
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems to work everything as intended on `nixpkgs-unstable`, so it feels that we just have to upgrade podman and its dependencies on `nixos-unstable`, right?
