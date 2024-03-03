From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tinygo: 0.30.0 -> 0.31.1
Date: Sun, 03 Mar 2024 20:16:24 +0000
Message-ID: <262346.rc1510385181@nixpkgs.nixlore.dev>
In-Reply-To: <262346.rc1507934910@nixpkgs.nixlore.dev>
References: <262346@nixpkgs.nixlore.dev> <262346.rc1507934910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262346#discussion_r1510385181
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/0002-buildid.patch b/pkgs/development/compilers/tinygo/0002-buildid.patch

Yes, thank you! I was able to remove the buildid workaround patch with your patch.
If I understand correctly, all it does is make sure the binary has a valid build ID? That is, it make sure the build ID isn't stripped?
