From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis_5-bin: rename from ocis-bin
Date: Sun, 30 Mar 2025 13:05:23 +0000
Message-ID: <394598.c2764555219@nixpkgs.nixlore.dev>
In-Reply-To: <394598@nixpkgs.nixlore.dev>
References: <394598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394598#issuecomment-2764555219
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhankas @danth This PR does not update any versions. It renames ocis-bin to ocis-bin5 and updates the nixos module. In my next PR I will add ocis-bin70 and ocis-bin71, and update the nixos module to choose correctly based on state version.

This is all working very well, I am already running ocis 7.1 with on a couple nixos servers. The upgrade process is manual, but works smoothly.
