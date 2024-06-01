From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-31
Date: Sat, 01 Jun 2024 06:49:05 +0000
Message-ID: <316075.c2143328940@nixpkgs.nixlore.dev>
In-Reply-To: <316075@nixpkgs.nixlore.dev>
References: <316075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316075#issuecomment-2143328940
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] python3Packages.pydantic fails to build
  - both pythons, probably all platforms
  - blocks thousands of reverse dependencies
  - https://hydra.nixos.org/build/261955766
