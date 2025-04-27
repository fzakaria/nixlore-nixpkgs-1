From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 12:29:00 +0000
Message-ID: <402115.c2833434965@nixpkgs.nixlore.dev>
In-Reply-To: <402115@nixpkgs.nixlore.dev>
References: <402115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402115#issuecomment-2833434965
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't this just end up included in the next release of `file`? If so, why patch it _right now_ for nix? Granted, releases don't come often with this package.

To be fair, both [debian](https://git.in-ulm.de/cbiedl/file/src/master/debian/patches/1733427672.FILE5_46-14-g60b2032b.pr-571-jschleus-some-zip-files-are-misclassified-as-data.patch) and [arch](https://gitlab.archlinux.org/archlinux/packaging/packages/file/-/blob/main/0002-PR-571-jschleus-Some-zip-files-are-misclassified-as-data.patch?ref_type=heads) include this patch.

But then again, [alpine](https://gitlab.alpinelinux.org/alpine/aports/-/tree/master/main/file) and [fedora](https://src.fedoraproject.org/rpms/file/tree/rawhide) don't...
