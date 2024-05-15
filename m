From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: fix build
Date: Wed, 15 May 2024 19:46:02 +0000
Message-ID: <312020.c2113335742@nixpkgs.nixlore.dev>
In-Reply-To: <312020@nixpkgs.nixlore.dev>
References: <312020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312020#issuecomment-2113335742
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if we really need the `udev` and `xorg.libXxf86vm` deps in the library path as I ran a Minecraft instance and it seemed to have run fine. Not removing those yet since I haven't done any exhaustive testing.
