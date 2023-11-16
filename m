From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Thu, 16 Nov 2023 16:43:51 +0000
Message-ID: <267890.c1814827254@nixpkgs.nixlore.dev>
In-Reply-To: <267890@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#issuecomment-1814827254
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chose to not include my attempts at getting vmware to use our native libraries instead of using their fallbacks..

I couldn't get it to work. It's missing `libnfc-types.so` and `diskLibWrapper.so` which aren't in the unpacked source.
