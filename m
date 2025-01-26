From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: 2025.01.13 -> 2025.02.14
Date: Sun, 26 Jan 2025 07:59:42 +0000
Message-ID: <375644.c2614262269@nixpkgs.nixlore.dev>
In-Reply-To: <375644@nixpkgs.nixlore.dev>
References: <375644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375644#issuecomment-2614262269
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cemu` build failure does not appear related

However, when trying to build my package, I get the following error
```
read_contents("/nix/store/mnl9p4szjgbjb9sm1pd0dszbfgrrq3g7-vcpkg-2025.01.13/share/vcpkg/scripts/vcpkgTools.xml"): No such file or directory
```
Could be related to https://github.com/microsoft/vcpkg/issues/43297

So we need more investigation before merging
