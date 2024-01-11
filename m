From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove old migration warnings
Date: Thu, 11 Jan 2024 10:01:17 +0000
Message-ID: <279890.c1886761608@nixpkgs.nixlore.dev>
In-Reply-To: <279890@nixpkgs.nixlore.dev>
References: <279890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279890#issuecomment-1886761608
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How old are the errors exactly?
I usually keep in the package defaults for the past three stable releases in: https://github.com/NixOS/nixpkgs/blob/6707b97f005bddb25d513e282fb0d21af768bb9a/nixos/modules/services/web-apps/nextcloud.nix#L742-L744
I'd suggest we do the same here to provide a somewhat consistent experience (I mean, removed options are not necessarily in the release notes, aren't they?).

If all removed options are from before 22.11, then this is good to go IMHO.
