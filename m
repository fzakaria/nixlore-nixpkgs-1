From: "iggyZiggy" <iggyZiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Fri, 08 Mar 2024 11:20:10 +0000
Message-ID: <267408.c1985518965@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-1985518965
X-GitHub-Login: iggyZiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've fixed it by adding: libgpg-error to hardware.opengl.extraPackages along with other stuff from this thread :)
