From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdfview: exit on startup
Date: Sun, 06 Oct 2024 19:42:02 +0000
Message-ID: <340048.c2395558967@nixpkgs.nixlore.dev>
In-Reply-To: <340048@nixpkgs.nixlore.dev>
References: <340048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340048#issuecomment-2395558967
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been bothering me too. As suggested by [this old upstream help thread](https://forum.hdfgroup.org/t/building-hdfview-3-1-0-on-centos-6-swt-library-not-found/5698), I tried to `cp ${swt}/jars/swt.jar` to replace the vendored `swt.jar` used by `hdfview.src`, but it failed to build due to missing symbols. I suspect this is because our `swt` is very outdated (See https://github.com/NixOS/nixpkgs/issues/219771 )

Because this issue is open for a long time, and I don't see a solution in the near future, I opened https://github.com/NixOS/nixpkgs/pull/346931 to raise the awareness of this issue.
