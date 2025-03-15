From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Sat, 15 Mar 2025 09:01:12 +0000
Message-ID: <361461.c2726364808@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2726364808
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tasks/filesystems/bcachefs.nix` is relevant in that our normal ISO uses the default LTS kernel (which is 6.12 now) that supports Bcachefs, while the current module requires the latest kernel, which is unnecessary now.

I'll remove explicit keyring link now.
