From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mattermost_8.1.10_=E2=86=92_9.5.1?=
Date: Sun, 25 Feb 2024 19:09:35 +0000
Message-ID: <291409.c1963032421@nixpkgs.nixlore.dev>
In-Reply-To: <291409@nixpkgs.nixlore.dev>
References: <291409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291409#issuecomment-1963032421
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, one more question: adding `"cmd/mmctl"` to the `subPackages` attribute of this package builds a working version of the `mmctl` cli admin tool, which is currently [packaged separately in nixpkgs](https://github.com/NixOS/nixpkgs/blob/46f83cdd85f4624dc632b21c101beb9b5e8225d4/pkgs/tools/misc/mmctl/default.nix) although it lives in the same upstream git repository as mattermost itself.

Is there any benefit to having it separate, or would it make sense to merge these two packages & add an alias for the `mmctl` package onto `mattermost`?

(cc @mgdelacroix @ppom0 since you are maintainers of the `mmctl` package)
