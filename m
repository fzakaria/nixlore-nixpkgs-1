From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix python build
Date: Tue, 31 Dec 2024 20:05:53 +0000
Message-ID: <369622.c2566689089@nixpkgs.nixlore.dev>
In-Reply-To: <369622@nixpkgs.nixlore.dev>
References: <369622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369622#issuecomment-2566689089
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `trustme` is only required for tests and isn’t security critical in any way, I guess it should be fine to add yet another package here, and it’s probably better than disabling a bunch of tests, but it’s scary to imagine how many more times this might happen before upstream Ceph gets their stuff sorted… cc @mweinelt @natsukium for sign‐off on more Ceph Python copy‐paste.

I think it’s okay to investigate the other build issues in a follow‐up PR.
