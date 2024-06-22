From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 2.11.0 -> 2.12.1
Date: Sat, 22 Jun 2024 08:16:02 +0000
Message-ID: <319276.rc1649599820@nixpkgs.nixlore.dev>
In-Reply-To: <319276.patch.de493c4f8cf6@nixpkgs.nixlore.dev>
References: <319276@nixpkgs.nixlore.dev> <319276.patch.de493c4f8cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319276#discussion_r1649599820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix

Looks like libxml2 may be no longer used by tests.
