From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: prefer `/dev/mapper` paths for mounts
Date: Thu, 17 Jul 2025 23:17:57 +0000
Message-ID: <424814.c3085800602@nixpkgs.nixlore.dev>
In-Reply-To: <424814@nixpkgs.nixlore.dev>
References: <424814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424814#issuecomment-3085800602
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to look and make sure this doesn't break LVM stuff. At least in scripted stage 1, I know LVM is treated kinda funky, and I'm not 100% if it will create the same `/dev/mapper` links you'd have in stage 2 when you're running `nixos-generate-config`.
