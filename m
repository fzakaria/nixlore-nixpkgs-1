From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl fails to precompile / Graphics wont work
Date: Thu, 31 Oct 2024 23:37:07 +0000
Message-ID: <350790.c2451021445@nixpkgs.nixlore.dev>
In-Reply-To: <350790@nixpkgs.nixlore.dev>
References: <350790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350790#issuecomment-2451021445
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so on niri:

1. in a separate terminal, run `xwayland-satellite`
2. `export DISPLAY=:0`
3. `export LD_LIBRARY_PATH=/run/opengl-driver/lib`
4. `unset WAYLAND_DISPLAY`
5. profit
