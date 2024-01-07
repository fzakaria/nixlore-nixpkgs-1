From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-nixos-amis: packages nixos/maintainers/scripts/ec2/create-amis.sh
Date: Sun, 07 Jan 2024 14:30:15 +0000
Message-ID: <277079.c1880075419@nixpkgs.nixlore.dev>
In-Reply-To: <277079@nixpkgs.nixlore.dev>
References: <277079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277079#issuecomment-1880075419
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response. Please have a look at https://GitHub.com/nixos/amis   . The upload script i use there is exposed as a flake.

It has some neat properties like being fully idempotent.

It'll also be the place where I will run the automation to regularly update the AMIs going forward.
