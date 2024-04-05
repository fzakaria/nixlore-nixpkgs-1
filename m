From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.11 iteration 7 - 2024-04-04
Date: Fri, 05 Apr 2024 06:03:55 +0000
Message-ID: <301438.c2039012432@nixpkgs.nixlore.dev>
In-Reply-To: <301438@nixpkgs.nixlore.dev>
References: <301438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301438#issuecomment-2039012432
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.eventlet` regressed in tests, blocking very many builds
  https://hydra.nixos.org/build/255402898/nixlog/1/tail
  /cc maintainer @SuperSandro2000
  BTW, [recent tags](https://github.com/eventlet/eventlet/tags) mention some security fixes.
  Fixed by edf6bad503c6eaa87a14758aadd186f0a9f6c22f
