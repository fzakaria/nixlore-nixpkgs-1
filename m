From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Mon, 17 Feb 2025 12:13:31 +0000
Message-ID: <381224.c2662941230@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2662941230
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried splitting the build and install phases btw, but then the build always fails with a "no space left on device" error, even after increasing the VM disk image size to 32G.
