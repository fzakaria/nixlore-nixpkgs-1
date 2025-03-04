From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix missing GN dependency
Date: Tue, 04 Mar 2025 16:51:24 +0000
Message-ID: <386846.c2698318476@nixpkgs.nixlore.dev>
In-Reply-To: <386846@nixpkgs.nixlore.dev>
References: <386846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386846#issuecomment-2698318476
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The patch is to `BUILD.gn` for Chromium. [GN](https://gn.googlesource.com/gn/) generates Ninja so I assumed this was related to the Ninja build of Chromium components.

@K900 I'm fine with that, but I also like this since it makes the provenance of the patch very clear. @SuperSandro2000 do you have preference?
