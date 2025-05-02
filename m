From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyopengl: Unable to find an OpenGL or GL library
Date: Fri, 02 May 2025 20:52:29 +0000
Message-ID: <403733.c2848100638@nixpkgs.nixlore.dev>
In-Reply-To: <403733@nixpkgs.nixlore.dev>
References: <403733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403733#issuecomment-2848100638
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it worked for me with my nix-ld setup, but i managed to reproduce your error with 

    env -i nix-shell -I nixpkgs=./. -p python3Packages.pyopengl --run "python3 -c 'from OpenGL import GL, GLX'"

please view

* https://github.com/NixOS/nixpkgs/pull/403739
