From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Sun, 07 Jul 2024 09:34:09 +0000
Message-ID: <321935.c2212386882@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2212386882
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we run the activation script outside of the container before we invoke nspawn? Just like we do with systemd stage1/stage2?
