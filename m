From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: fix nix-update-script version-regex and webapp auto-update
Date: Wed, 05 Jun 2024 10:22:41 +0000
Message-ID: <316812.c2149437459@nixpkgs.nixlore.dev>
In-Reply-To: <316812@nixpkgs.nixlore.dev>
References: <316812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316812#issuecomment-2149437459
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this locally by invoking `nix-update` with the new regex by hand. It works fine for updating from 9.5.5 to 9.5.6, but still fails to update the hash for the frontend webapp.

So I'm not sure how useful it'll be in practice, since if we ever forget to then manually update the webapp and ship out-of-sync versions of frontend and server, that'd probably not be good (I have never tried running different versions of frontend & server together, but afaik it is not supported by upstream in any way).
