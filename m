From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: disable incompatible hardening options in cpu bit size cross
Date: Sun, 25 Aug 2024 04:13:16 +0000
Message-ID: <335023.c2308647508@nixpkgs.nixlore.dev>
In-Reply-To: <335023@nixpkgs.nixlore.dev>
References: <335023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335023#issuecomment-2308647508
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely, it'll probably a more reasonable change to use `hardeningUnsupportedFlagsByTargetPlatform` in more cases because of nuisances between different packages.
