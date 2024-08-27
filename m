From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Tue, 27 Aug 2024 09:53:56 +0000
Message-ID: <336817.c2312074077@nixpkgs.nixlore.dev>
In-Reply-To: <336817@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#issuecomment-2312074077
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I go about it?

check if mount that has a space in its name was successful, `machine.wait_for_unit("... .mount")` in a test
I think [this](https://github.com/NixOS/nixpkgs/blob/1a638589b3d740a711ee5fb44f81831267752b27/nixos/tests/filesystems-overlayfs.nix) test is a good example of this test function.
