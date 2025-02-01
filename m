From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: fix btrfs images
Date: Sat, 01 Feb 2025 23:24:43 +0000
Message-ID: <378579.c2629158276@nixpkgs.nixlore.dev>
In-Reply-To: <378579@nixpkgs.nixlore.dev>
References: <378579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378579#issuecomment-2629158276
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-adding the unshare call seems to break building images with binfmt/qemu-user again, which is why it was initially removed. Is there any known workaround that isn't cross compilation?
