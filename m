From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eigen_3_4_0: init at 3.4.0, migrate eigen{,2,_3_4_0} to by-name
Date: Wed, 23 Apr 2025 12:26:22 +0000
Message-ID: <389101.rc2055936114@nixpkgs.nixlore.dev>
In-Reply-To: <389101.rc1990226404@nixpkgs.nixlore.dev>
References: <389101@nixpkgs.nixlore.dev> <389101.rc1990226404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389101#discussion_r2055936114
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_3_4_0/include-dir.patch b/pkgs/by-name/ei/eigen_3_4_0/include-dir.patch

> IMO the maintenance burden is far larger when two packages have to go though a common generic.nix

Yes, because that requires making `.override` and `.overrideAttrs` actually work, which could be considered one of the main value propositions of Nixpkgs
