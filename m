From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 09:19:34 +0000
Message-ID: <262789.rc1368369375@nixpkgs.nixlore.dev>
In-Reply-To: <262789.patch.456779edc2c5@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.patch.456779edc2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368369375
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix

Why do we need 2 different derivations(`fetch-artifacts.nix` and `prepare-artifacts.nix`)?
