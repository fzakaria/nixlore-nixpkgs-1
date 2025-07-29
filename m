From: "xkns" <xkns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Tue, 29 Jul 2025 09:13:46 +0000
Message-ID: <360897.c3131451090@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-3131451090
X-GitHub-Login: xkns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`orca-slicer-v2.3.0` also seems to depend on `webkitgtk-2.48.3+abi=4.0` which then requires `libsoup-2.74.3`. I couldn't find an open issue to link to.

EDIT:
`orca-slicer` is a fork of `bambu-studio` which in turn is a fork of `prusa-slicer` which was forked from `slic3r`. Depending on how long ago those forks were, some of those might have the same issue.
