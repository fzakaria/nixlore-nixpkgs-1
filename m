From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-05
Date: Wed, 08 May 2024 09:39:17 +0000
Message-ID: <309297.c2100178031@nixpkgs.nixlore.dev>
In-Reply-To: <309297@nixpkgs.nixlore.dev>
References: <309297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309297#issuecomment-2100178031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.websockets` regressed tests, blocking many hundred builds
  - looks reproducible and cross-platform
  - log e.g. https://hydra.nixos.org/build/258898214/nixlog/1/tail
  - I noticed nothing upstream, at a glance: https://github.com/python-websockets/websockets/issues
  
  Uh, it was just flaky in the end?
