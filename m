From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt6: 6.8.1 -> 6.8.2
Date: Sat, 01 Feb 2025 17:17:01 +0000
Message-ID: <378283.c2629033779@nixpkgs.nixlore.dev>
In-Reply-To: <378283@nixpkgs.nixlore.dev>
References: <378283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378283#issuecomment-2629033779
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this broke on *-darwin:
- [x] https://hydra.nixos.org/build/287467599
- [x] https://hydra.nixos.org/build/287463973
