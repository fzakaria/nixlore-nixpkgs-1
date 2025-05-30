From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amf-headers: fix hash
Date: Fri, 30 May 2025 17:08:03 +0000
Message-ID: <412287.c2922916596@nixpkgs.nixlore.dev>
In-Reply-To: <412287@nixpkgs.nixlore.dev>
References: <412287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412287#issuecomment-2922916596
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird. looks like upstream ... retagged this release? https://github.com/GPUOpen-LibrariesAndSDKs/AMF/releases/tag/v1.4.36 tag is from April, but this package was bumped in February.

@ophestra two comments:
- convention is to open a branch in your fork, and then PR from that branch, not `master` ([reference](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests))
- this should likely target nixpkgs `staging` instead of `master` since it results in a ton of rebuilds
