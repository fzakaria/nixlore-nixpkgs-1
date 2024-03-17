From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sun, 17 Mar 2024 02:12:58 +0000
Message-ID: <287846.c2002281181@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2002281181
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like all the packages marked as broken are still maintained upstream. I did not look into fixing them yet.

I also looked at the sizes of all of the output derivations. They did increase a bit, but none of the outputs really blew up in size significantly, and none seem to be close to the 3 GB size limit.
