From: "Zetaphor" <Zetaphor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_request:_kando_=F0=9F=A5=A7_The_Cross-Platform_Pie_?= =?utf-8?q?Menu.?=
Date: Fri, 30 Aug 2024 14:36:24 +0000
Message-ID: <297267.c2321462545@nixpkgs.nixlore.dev>
In-Reply-To: <297267@nixpkgs.nixlore.dev>
References: <297267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297267#issuecomment-2321462545
X-GitHub-Login: Zetaphor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just looked at your PR. This looks like an awful lot of fiddling around to get this working. Thanks a ton! I'll try to not change much to the build system in the future 😉

Am I off base in thinking it would be easier/less fragile to just copy the binaries from the AppImage and bring in the same dependencies? 

I assume this is not preferred in the Nix philosophy? I'm interested in making an attempt at writing that build script when I have some free time (currently moving)
