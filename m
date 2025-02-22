From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkimg: Support bsd disklabel relocation
Date: Sat, 22 Feb 2025 16:21:54 +0000
Message-ID: <356038.c2676289555@nixpkgs.nixlore.dev>
In-Reply-To: <356038@nixpkgs.nixlore.dev>
References: <356038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356038#issuecomment-2676289555
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/359419#issuecomment-2676288752 same as this

it would be good to put the commit message in the patches themselves instead, since it are describing the (stored as a patch) changed to the packaged software more than it is describing the change to nixpkgs itself.

(The change to nixpkgs itself is roughly "apply patch to software, needed for reasons stated in the patch self, possibly with other details (if e.g. the patch had more general usages)". In other words if the patch is self-documenting, the change on Nixpkgs is pretty self-evident :))
