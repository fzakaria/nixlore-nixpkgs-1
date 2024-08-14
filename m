From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph 18.2.4 broken with cryptsetup/dmcrypt
Date: Wed, 14 Aug 2024 11:13:26 +0000
Message-ID: <334227.c2288473049@nixpkgs.nixlore.dev>
In-Reply-To: <334227@nixpkgs.nixlore.dev>
References: <334227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334227#issuecomment-2288473049
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 looking at [the current master branch patches](https://github.com/NixOS/nixpkgs/blob/55f73f0566d8db00b8ec108e7351f5fd01e98990/pkgs/tools/filesystems/ceph/default.nix#L323-L344) I do not see the mentioned third patch required to make this work as mentioned in both of my prior comments.
Am I missing something or was the third patch omitted by mistake?
