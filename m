From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Fri, 24 Nov 2023 11:50:07 +0000
Message-ID: <269401.c1825562785@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1825562785
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UUID=... works with latest bcachefs-tools (from master, and now that I checked it again it seems to work fine with nixpkgs's version, not sure what went wrong before). /dev/disk/by-uuid doesn't - I presume https://github.com/koverstreet/bcachefs-tools/pull/142 will help with that
