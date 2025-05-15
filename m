From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/application/graphics: use callPackage
Date: Thu, 15 May 2025 18:27:23 +0000
Message-ID: <406042.c2884718283@nixpkgs.nixlore.dev>
In-Reply-To: <406042@nixpkgs.nixlore.dev>
References: <406042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406042#issuecomment-2884718283
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this change broke `yacreader` in `master` as: https://hydra.nixos.org/job/nixpkgs/trunk/yacreader.x86_64-linux

```
Project ERROR: Could not find poppler-qt5
```
