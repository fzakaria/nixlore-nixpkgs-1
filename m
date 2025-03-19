From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Wed, 19 Mar 2025 20:56:08 +0000
Message-ID: <361461.c2738091192@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2738091192
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This requires an internet connection,

The installer is not able to perform an installation without internet access, last I checked. But yea, as a rescue tool that makes sense.

I still think we need to get rid of the `getty.helpLine` bit and just leave the keyring issue to either upstream or a separate PR. But other than that I'd be ok with merging this.
