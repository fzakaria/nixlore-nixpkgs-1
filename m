From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: Fix emergencyAccess to work with `null`.
Date: Mon, 19 Aug 2024 11:44:22 +0000
Message-ID: <334337.c2296375638@nixpkgs.nixlore.dev>
In-Reply-To: <334337@nixpkgs.nixlore.dev>
References: <334337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334337#issuecomment-2296375638
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, let's merge this in then. Having no access in terms of null is probably better than an eval error.
