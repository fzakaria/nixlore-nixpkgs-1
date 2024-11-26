From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: fix alias neovim is still in node-packages.nix
Date: Tue, 26 Nov 2024 22:52:17 +0000
Message-ID: <357119.c2502108306@nixpkgs.nixlore.dev>
In-Reply-To: <357119@nixpkgs.nixlore.dev>
References: <357119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357119#issuecomment-2502108306
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olafkfreund It was merged. So we just need hydra to build it into unstable. You can follow the progress of hydra [here](https://status.nixos.org/). This happens realistically every few days or so. Maybe a week or two max. The last successful build of unstable was a few days ago, but it was for a build 4 days before. So we'll need to wait for hydra to catch up now and build this or a more recent commit.
