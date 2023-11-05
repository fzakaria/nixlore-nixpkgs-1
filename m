From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MuJoCo Python bindings
Date: Sun, 05 Nov 2023 22:15:31 +0000
Message-ID: <262698.c1793862404@nixpkgs.nixlore.dev>
In-Reply-To: <262698@nixpkgs.nixlore.dev>
References: <262698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262698#issuecomment-1793862404
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have derivations that build at https://github.com/tmplt/nixpkgs/blob/3280b82643659959b74c8a51499bef28795b0a93/pkgs/applications/science/robotics/mujoco/default.nix. Before I PR I'm gonna see about pinning the last numerical dep (glm) and play around with the software a bit and hopefully stumble upon any eventual runtime issues.
