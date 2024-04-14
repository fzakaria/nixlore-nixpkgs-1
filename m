From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 14 Apr 2024 15:09:51 +0000
Message-ID: <272353.c2054092559@nixpkgs.nixlore.dev>
In-Reply-To: <272353@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#issuecomment-2054092559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] It now won't build on `*-darwin`, probably due to this update:
https://hydra.nixos.org/build/256131588
https://hydra.nixos.org/build/256069357
/cc the staging-next PR  #303527
