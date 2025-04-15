From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-04-03
Date: Tue, 15 Apr 2025 10:20:40 +0000
Message-ID: <395862.c2804567282@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862#issuecomment-2804567282
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `nixosTests.gitlab` regressed in this PR, blocking the `nixos-unstable` channel now
  ```
  gitlab: must succeed: mkdir -m 700 /root/.ssh
  gitlab # mkdir: cannot create directory ‘/root/.ssh’: File exists
  ```
  maintainers: @globin, @yayayayaka
  Hydra e.g. https://hydra.nixos.org/build/294952619
