From: "NikodemMarek" <NikodemMarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: init at 1.4.14
Date: Fri, 30 Aug 2024 19:46:58 +0000
Message-ID: <335359.c2322232031@nixpkgs.nixlore.dev>
In-Reply-To: <335359@nixpkgs.nixlore.dev>
References: <335359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335359#issuecomment-2322232031
X-GitHub-Login: NikodemMarek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, it's not darwin, I'm on nixos unstable
I'm not really sure what could be the cause, because from what I can see nixpks use `1.22.5` as the default go version
https://github.com/NixOS/nixpkgs/blob/9e01c0d1f78101e7cb42b5dd6f879a0295ec2fb1/pkgs/top-level/all-packages.nix#L24442
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.22.nix

for now this workaround works, so it may just be something messed up in my config
