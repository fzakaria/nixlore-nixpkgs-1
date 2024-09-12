From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.waylib: Fix build
Date: Thu, 12 Sep 2024 10:52:01 +0000
Message-ID: <341290.c2345965551@nixpkgs.nixlore.dev>
In-Reply-To: <341290@nixpkgs.nixlore.dev>
References: <341290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341290#issuecomment-2345965551
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`depsBuildBuild = [  pkg-config ];` should fix build, https://github.com/NixOS/nixpkgs/pull/292415
