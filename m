From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Sat, 28 Jun 2025 13:35:29 +0000
Message-ID: <408333.c3015270452@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#issuecomment-3015270452
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now https://github.com/NixOS/nixpkgs/pull/420658 is pushing to remove `e2fsprogs` from `libarchive`, and if that PR is merged then the cyclic dependency problem here should be gone. We can wait for that or merge this one in first, either way I have put a comment above the `libarchive'` hack already.
