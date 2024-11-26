From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: remove `hwclock -s` invocation
Date: Tue, 26 Nov 2024 19:41:07 +0000
Message-ID: <359309.c2501778408@nixpkgs.nixlore.dev>
In-Reply-To: <359309@nixpkgs.nixlore.dev>
References: <359309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359309#issuecomment-2501778408
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I'm not asking "why does the `hwclock` command fail." I'm asking "why does it only fail for this use of `runInLinuxVM` and not *all* uses?" It's not like `make-disk-image.nix` is using `runInLinuxVM` in any novel way.
