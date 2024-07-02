From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: allow logging in via fingerprint
Date: Tue, 02 Jul 2024 10:56:47 +0000
Message-ID: <321591.c2202734454@nixpkgs.nixlore.dev>
In-Reply-To: <321591@nixpkgs.nixlore.dev>
References: <321591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321591#issuecomment-2202734454
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be related to https://github.com/NixOS/nixpkgs/blob/09b3443ecb2c6a897a867ab421ba8234b939d6e3/nixos/modules/services/x11/display-managers/gdm.nix#L324, could you mkForce it to true and tell us the result? 

Fingerprint support on NixOS needs wider testing. Would love if you could help.
